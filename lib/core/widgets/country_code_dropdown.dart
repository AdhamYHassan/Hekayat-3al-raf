import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hekayat_3al_raf/core/models/country_phone_info.dart';
import 'package:hekayat_3al_raf/core/theming/colors_manager.dart';
import 'package:hekayat_3al_raf/core/theming/font_manager.dart';

/// Sealed union representing either a non-selectable section header
/// or a selectable country entry inside [CountryCodeDropdown].
sealed class CountryDropdownItem with CustomDropdownListFilter {
  const CountryDropdownItem();
}

final class CountrySectionHeaderItem extends CountryDropdownItem {
  final String title;

  const CountrySectionHeaderItem(this.title);

  @override
  bool filter(String query) => query.trim().isEmpty;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CountrySectionHeaderItem && other.title == title;

  @override
  int get hashCode => title.hashCode;
}

final class CountryEntryItem extends CountryDropdownItem {
  final CountryPhoneInfo country;
  final String langCode;

  const CountryEntryItem(this.country, this.langCode);

  @override
  bool filter(String query) {
    final clean = query.trim().toLowerCase();
    if (clean.isEmpty) return true;
    return country.nameAr.toLowerCase().contains(clean) ||
        country.nameEn.toLowerCase().contains(clean) ||
        (country.apiLabel?.toLowerCase().contains(clean) ?? false) ||
        country.dialCode.toLowerCase().contains(clean) ||
        country.code.toLowerCase().contains(clean);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CountryEntryItem && other.country.code == country.code;

  @override
  int get hashCode => country.code.hashCode;
}

/// Searchable two-section country code dropdown powered by `animated_custom_dropdown`.
class CountryCodeDropdown extends StatefulWidget {
  final CountryPhoneInfo selectedCountry;
  final ValueChanged<CountryPhoneInfo> onCountryChanged;
  final bool enabled;

  const CountryCodeDropdown({
    super.key,
    required this.selectedCountry,
    required this.onCountryChanged,
    this.enabled = true,
  });

  @override
  State<CountryCodeDropdown> createState() => _CountryCodeDropdownState();
}

class _CountryCodeDropdownState extends State<CountryCodeDropdown> {
  late SingleSelectController<CountryDropdownItem> _controller;

  @override
  void initState() {
    super.initState();
    _controller = SingleSelectController<CountryDropdownItem>(
      CountryEntryItem(widget.selectedCountry, 'ar'),
    );
  }

  @override
  void didUpdateWidget(covariant CountryCodeDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedCountry.code != widget.selectedCountry.code) {
      final lang = context.locale.languageCode;
      _controller.value = CountryEntryItem(widget.selectedCountry, lang);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<CountryDropdownItem> _buildSectionedItems(String lang) {
    final countries = CountryPhoneInfo.activeCountries;
    final popular = countries.where((c) => c.isPopularEffective).toList();
    final others = countries.where((c) => !c.isPopularEffective).toList();

    final items = <CountryDropdownItem>[];
    if (popular.isNotEmpty) {
      items.add(CountrySectionHeaderItem('countries.popular'.tr()));
      items.addAll(popular.map((c) => CountryEntryItem(c, lang)));
    }
    if (others.isNotEmpty) {
      items.add(CountrySectionHeaderItem('countries.all'.tr()));
      items.addAll(others.map((c) => CountryEntryItem(c, lang)));
    }
    return items;
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.locale.languageCode;
    final items = _buildSectionedItems(lang);

    return CustomDropdown<CountryDropdownItem>.search(
      controller: _controller,
      items: items,
      enabled: widget.enabled,
      excludeSelected: false,
      canCloseOutsideBounds: true,
      overlayHeight: 360.h,
      searchHintText: 'countries.search_hint'.tr(),
      noResultFoundText: 'countries.no_results'.tr(),
      closedHeaderPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 11.h),
      expandedHeaderPadding: EdgeInsets.symmetric(
        horizontal: 12.w,
        vertical: 11.h,
      ),
      listItemPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      itemsListPadding: EdgeInsets.only(bottom: 8.h),
      decoration: CustomDropdownDecoration(
        closedFillColor: ColorManager.primaryLight.withValues(alpha: 0.25),
        expandedFillColor: ColorManager.primaryDark,
        closedBorder: Border.all(
          color: ColorManager.gold.withValues(alpha: 0.18),
          width: 1,
        ),
        expandedBorder: Border.all(
          color: ColorManager.gold.withValues(alpha: 0.4),
          width: 1.2,
        ),
        closedBorderRadius: BorderRadius.circular(12.r),
        expandedBorderRadius: BorderRadius.circular(12.r),
        closedSuffixIcon: Icon(
          CupertinoIcons.chevron_down,
          size: 14.sp,
          color: ColorManager.goldLight,
        ),
        expandedSuffixIcon: Icon(
          CupertinoIcons.chevron_up,
          size: 14.sp,
          color: ColorManager.goldLight,
        ),
        noResultFoundStyle: AppFonts.ibmPlexSansArabic(
          fontSize: 12.sp,
          color: ColorManager.paper400,
        ),
        searchFieldDecoration: SearchFieldDecoration(
          fillColor: ColorManager.primaryLight.withValues(alpha: 0.35),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 10.h,
          ),
          textStyle: AppFonts.ibmPlexSansArabic(
            fontSize: 12.5.sp,
            color: ColorManager.paper100,
          ),
          hintStyle: AppFonts.ibmPlexSansArabic(
            fontSize: 12.sp,
            color: ColorManager.paper400.withValues(alpha: 0.65),
          ),
          prefixIcon: Icon(
            CupertinoIcons.search,
            size: 16.sp,
            color: ColorManager.gold.withValues(alpha: 0.75),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(
              color: ColorManager.gold.withValues(alpha: 0.2),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(
              color: ColorManager.gold.withValues(alpha: 0.6),
            ),
          ),
        ),
        listItemDecoration: ListItemDecoration(
          selectedColor: ColorManager.gold.withValues(alpha: 0.14),
          highlightColor: ColorManager.primaryLight.withValues(alpha: 0.4),
        ),
      ),
      headerBuilder: (context, selectedItem, enabled) {
        final country = selectedItem is CountryEntryItem
            ? selectedItem.country
            : widget.selectedCountry;
        return Row(
          children: [
            Text(country.flag, style: TextStyle(fontSize: 17.sp)),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                country.displayLabel(lang),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppFonts.ibmPlexSansArabic(
                  fontSize: 12.5.sp,
                  fontWeight: FontWeight.w600,
                  color: ColorManager.paper100,
                ),
              ),
            ),
          ],
        );
      },
      listItemBuilder: (context, item, isSelected, onItemSelect) {
        if (item is CountrySectionHeaderItem) {
          return GestureDetector(
            onTap: () {},
            behavior: HitTestBehavior.opaque,
            child: Container(
              padding: EdgeInsets.only(top: 6.h, bottom: 4.h),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: ColorManager.gold.withValues(alpha: 0.15),
                    width: 0.8,
                  ),
                ),
              ),
              child: Text(
                item.title,
                style: AppFonts.ibmPlexSansArabic(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorManager.paper400.withValues(alpha: 0.85),
                ),
              ),
            ),
          );
        }

        final entry = item as CountryEntryItem;
        final country = entry.country;

        return Row(
          children: [
            Text(country.flag, style: TextStyle(fontSize: 17.sp)),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                country.displayLabel(lang),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppFonts.ibmPlexSansArabic(
                  fontSize: 12.5.sp,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                  color: isSelected
                      ? ColorManager.goldLight
                      : ColorManager.paper100,
                ),
              ),
            ),
            if (isSelected) ...[
              SizedBox(width: 6.w),
              Icon(
                CupertinoIcons.checkmark_alt,
                size: 16.sp,
                color: ColorManager.gold,
              ),
            ],
          ],
        );
      },
      onChanged: (value) {
        if (value is CountryEntryItem) {
          widget.onCountryChanged(value.country);
        } else {
          // Restore previous country if a section header was somehow triggered
          _controller.value = CountryEntryItem(widget.selectedCountry, lang);
        }
      },
    );
  }
}
