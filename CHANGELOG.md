## Unreleased
- `BEGIN:` component names that are neither known components nor `X-` custom components (for example `BEGIN:VPARSER` or `BEGIN:V]EVENT`) raise `ParseError` instead of `NameError`, `ArgumentError` or `NoMethodError`. `X-` names (for example `BEGIN:X-EVENT-SERIES`) and registered RFC components we do not model (`VAVAILABILITY`, `AVAILABLE`, `PARTICIPANT`, `VLOCATION`, `VRESOURCE`, `VVENUE`) still parse as custom components.

## 2.14.0 - 2026-11-21
- Merge timezones with the same TZID when adding them to a calendar, so each TZID is output once with DAYLIGHT and STANDARD observances covering every added date, including rule changes between them (#205). Adds `TZInfo::Timezone#ical_timezone_for_range`. `add_timezone` now returns the timezone in the calendar, which is the existing one after a merge.
- Add `Calendar#rebuild_timezones` to regenerate timezones with TZInfo identifiers from the dates the calendar's events use them for, adding any that are missing, such as to replace duplicate VTIMEZONEs parsed from a file.
- Evaluate a timezone observance's RRULE UNTIL as UTC, so its last occurrence east of UTC is not dropped.
- Generate correct timezone RRULEs for timezones with rules like Sun >= 2 - sunxiuguo

## 2.13.0 - 2026-10-11
- Generate `CATEGORIES` as a single comma-separated line instead of one line per value, matching how Google Calendar and Nextcloud expect it (#226). Setting `categories = [...]` now stores the joined value as one item, so code that reads `#categories` expecting one entry per category will see a single combined entry instead; `append_categories` is unaffected and still adds a separate line. - Carlos Kvasir
- Replace OpenStruct with Structs in Duration, Recur and UtcOffset values and drop the ostruct dependency (#329). Requires Ruby 2.5 or newer, for `Struct`'s `keyword_init:`. The parts keep the same readers and setters, but `#value` is now a Struct, so assigning an attribute that isn't one of its parts raises `NoMethodError`. - David Corson-Knowles
- Correct negative fractional-hour TZInfo offsets - ac1982

## 2.12.5 - 2026-09-25
- Generate timezone transition onsets and recurrence dates using the previous UTC offset. - Ben Abulafia
- Limit parsing depth
- Remove TZID from DATE values - Henry Blyth

## 2.12.4 - 2026-07-31
- TEXT unescape fix - Vincent Gao

## 2.12.3 - 2026-05-13
- Memory use optimization - Jared Menard
- Run CI against Ruby 4.0 - Artem Chubchenko

## 2.12.2 - 2026-03-21
- Fix a potential property injection issue through escaping control characters in URI values - Wes Ring

## 2.12.1 - 2025-10-19
- Fix a problem with invalid ics generation for calendars with custom properties that include a `tzid` parameter.

## 2.12.0 - 2025-09-26
- Support timezone lookup by Windows names - Ronak Gothi

## 2.11.2 - 2025-06-21
- Deal with more bad value parameter values by falling back to the property default type

## 2.11.1 - 2025-06-06
 - Gracefully deal with malformed ics files that use spaces in the value parameter instead of hyphens

## 2.11.0 - 2025-04-12
 - Require gems for ruby 3.4 that used to be in stdlib - Go Sueyoshi
 - Refactor how timezone offsets are calculated - Pat Allan
    - 'tzid' param is always returned as an array when accessing `ical_params` directly, rather than matching whatever the input parsed. ICS output remains unchanged

## 2.10.3 - 2024-09-21
 - Override Icalendar::Value.== so that value objects can be compared to each other.
 - Correctly load activesupport before activesupport/time
 - Load ostruct to address deprecation warning - aki77

## 2.10.2 - 2024-07-21
 - Raise Icalendar::Parser::ParseError on bad .ics file input instead of RuntimeError - Micah Geisel
 - Remove Ruby 3.0 from the test matrix - still should work for now with ice_cube < 0.17.0
 - Add Ruby 3.3 to the test matrix
 - Move from old History.txt file to modern CHANGELOG.md - Guillaume Briday

## 2.10.1 - 2023-12-01
 - Parsing now handles VTIMEZONE blocks defined after their TZID is used in events and other components

## 2.10.0 - 2023-11-01
 - Add changelog metadata to gemspec - Juri Hahn
 - Attempt to rescue timezone info when given a nonstandard tzid with no VTIMEZONE
 - Move Values classes that shouldn't be directly used into Helpers module

## 2.9.0 - 2023-08-11
 - Always include the VALUE of Event URLs for improved compatibility - Sean Kelley
 - Improved parse performance - Thomas Cannon
 - Add helper methods for other Calendar method verbs
 - bugfix: Require stringio before use in Parser - vwyu

## 2.8.0 - 2022-07-10
 - Fix compatibility with ActiveSupport 7 - Pat Allan
 - Set default action of "DISPLAY" on alarms - Rikson
 - Add license information to gemspec - Robert Reiz
 - Support RFC7986 properties - Daniele Frisanco

## 2.7.1 - 2021-03-14
 - Recover from bad line-wrapping code that splits in the middle of Unicode code points
 - Add a verbose option to the Parser to quiet some of the chattier log entries

## 2.7.0 - 2020-09-12
 - Handle custom component names, with and without X- prefix
 - Fix Component lookup to avoid namespace collisions

## 2.6.1 - 2019-12-07
 - Improve performance when generating large ICS files - Alex Balhatchet

## 2.6.0 - 2019-11-26
 - Improve performance for calculating timezone offsets - Justin Howard
 - Make it possible to de/serialize with Marshal - Pawel Niewiadomski
 - Avoid FrozenError when running with frozen_string_literal
 - Update minimum Ruby version to supported versions

## 2.5.3 - 2019-03-04
 - Improve parsing performance - nehresma
 - Support tzinfo 2.0 - Misty De Meo

## 2.5.2 - 2018-12-08
 - Remove usage of the global TimezoneStore instance, in favor of a local variable in the parser
 - Deprecate TimezoneStore class methods

## 2.5.1 - 2018-10-30
 - Fix usage without ActiveSupport installed.

## 2.5.0 - 2018-09-10
 - Set timezone information from VTIMEZONE components in cases that ActiveSupport can't figure it out (or isn't installed)
 - Prevent rewinding the Parser IO input during parsing - Niels Laukens
 - Update tested/supported ruby versions & documentation updates.

## 2.4.1 - 2016-09-03
 - Fix parsing multiple calendars or components in same file - Patrick Schnetger
 - Fix multi-byte folding bug - Niels Laukens
 - Fix typos across the code - Martin Edenhofer & yuuji.yaginuma

## 2.4.0 - 2016-07-04
 - Enable parsing individual ICalendar components - Patrick Schnetger
 - many bug fixes. Thanks to Quan Sun, Garry Shutler, Ryan Bigg, Patrick Schnetger and others
 - README/documentation updates. Thanks to JonMidhir and Hendrik Sollich

## 2.3.0 - 2015-04-26
 - fix value parameter for properties with multiple values
 - fix error when assigning Icalendar::Values::Array to a component
 - Fall back to Icalendar::Values::Date if Icalendar::Values::DateTime is not given a properly formatted value
 - Downcase the keys in ical_params to ensure we aren't assigning both tzid and TZID

## 2.2.2 - 2014-12-27
 - add a `has_#{component}?` method for testing if component exists - John Hope
 - add documentation & tests for organizer attribute - Ben Walding

## 2.2.1 - 2014-12-03
 - Prevent crashes when using ActiveSupport::TimeWithZone in multi-property DateTime fields - Danny (tdg5)
 - Ensure TimeWithZone is loaded before using, not just ActiveSupport - Jeremy Evans
 - Improve error message on unparseable DateTimes - Garry Shutler

## 2.2.0 - 2014-09-23
 - Default to non-strict parsing
 - Enable sorting events by dtstart - Mark Rickert
 - Better tolerate malformed lines in parser - Garry Shutler
 - Deduplicate timezone code - Jan Vlnas
 - Eliminate warnings - rochefort

## 2.1.2 - 2014-09-10
 - Fix timezone abbreviation generation - Jan Vlnas
 - Fix timezone repeat rules for end of month

## 2.1.1 - 2014-07-23
 - Quiet TimeWithZone support logging
 - Use SecureRandom.uuid - antoinelyset

## 2.1.0 - 2014-06-17
 - Enable parsing all custom properties, not just X- prefixed ones
   Requires non-strict parsing
 - Fixed bugs when using non-MRI ruby interpreters
 - Fix bug copying OpenStruct-backed value types

## 2.0.1 - 2014-04-27
 - Re-add support for ruby 1.9.2

## 2.0.0 - 2014-04-22
 - Add Icalendar.logger class & logging in Parser
 - Support tzinfo ~> 0.3 and ~> 1.1

## 2.0.0.beta.2 - 2014-04-11
 - Add uid & acknowledged fields from valarm extensions
 - Swallow NoMethodError on non-strict parsers
 - Expose a parse_property method on Icalendar::Parser

## 2.0.0.beta.1 - 2014-03-30
 - Rewrite for easier development going forward.

## 1.5.2 - 2014-02-22
 - Output timezone components first
 - Fix undefined local variable or method 'e' - Jason Stirk

## 1.5.1 - 2014-02-27
 - Check for dtend existence before setting timezone - Jonas Grau
 - Clean up and refactor components - Kasper Timm Hansen

## 1.5.0 - 2013-12-06
 - Support for custom x- properties - Jake Craige

## 1.4.5 - 2013-11-14
 - Fix Geo accessor methods - bouzuya
 - Add ical_multiline_property :related_to for Alarm
 - Allow using multi setters to append single values

## 1.4.4 - 2013-11-05
 - Allow user to handle TZInfo::AmbiguousTime error - David Bradford
 - Better handling of multiple exdate and rdate values

## 1.4.3 - 2013-09-18
 - Fix concatenation of multiple BYWEEK or BYMONTH recurrence rules

## 1.4.2 - 2013-09-11
 - Double Quote parameter values that contain forbidden characters
 - Update Component#respond_to? to match Ruby 2.0 - Keith Marcum

## 1.4.1 - 2013-06-25
 - Don't escape semicolon in GEO property - temirov
 - Allow access to various parts of RRule class

## 1.4.0 - 2013-05-21
 - Implement ACKNOWLEDGED property for VALARM - tsuzuki08
 - Output VERSION property as first line after BEGIN:VCALENDAR
 - Check for unbounded timezone transitions in tzinfo

## 1.3.0 - 2013-03-31
 - Lenient parsing mode ignores unknown properties - David Grandinetti
 - VTIMEZONE positive offsets properly have "+" prepended (Fixed issue
#18) - Benjamin Jorgensen (sorry for misspelling your last name)

## 1.2.4 - 2013-03-26
 - Proxy component values now frozen in Ruby 2.0 (Fixed issue #17)
 - Clean up gemspec for cleaner installing via bundler/git

## 1.2.3 - 2013-03-09
 - Call `super` from Component#method_missing
 - Clean up warnings in test suite
 - Add Gemfile for installing development dependencies

## 1.2.2 - 2013-02-16
 - added TZURL property to Timezone component - spacepixels
 - correct days in RRule ("[TU,WE]" -> "TU,WE") - Christoph Finkensiep

## 1.2.1 - 2012-11-12
 - Adds uid property to alarms to support iCloud - Jeroen Jacobs
 - Fix up testing docs - Eric Carty-Fickes
 - Fix parsing property params that have : in them - Sean Dague
 - Clean up warnings in test suite - Sean Dague

## 1.2.0 - 2012-08-30
* Fix calendar handling for dates < 1000 - Ryan Ahearn
* Updated license to GPL/BSD/Ruby at users option

## 1.1.6 - 2011-03-10
* Fix todo handling (thanks to Frank Schwarz)
* clean up a number of warnings during test runs

## 1.1.5 - 2010-06-21
* Fix for windows line endings (thanks to Rowan Collins)

## 1.1.4 - 2010-04-23
* Fix for RRULE escaping
* Fix tests so they run under 1.8.7 in multiple environments
* Readme fix

## 1.1.3 - 2010-03-15
* Revert component sorting behavior that I was trying to make
the tests run more consistantly on different platforms.
* Added new test for multiple events in a calendar which caught that break.

## 1.1.2 - 2010-03-10

* Convert project to newgem to make for easier publishing
