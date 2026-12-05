## Moodle - Block User Favorites

[![CI Status](https://github.com/LdesignMedia/moodle-block-user_favorites/workflows/ci/badge.svg)](https://github.com/LdesignMedia/moodle-block-user_favorites/actions/workflows/ci.yml)

A block plugin that gives users a method to mark pages as bookmarks/favourites for quick access.

## Author
<img src="https://ldesignmedia.nl/themes/ldesignmedia/assets/images/logo/logo.svg" alt="ldesignmedia" height="70px">

* Author: Luuk Verhoeven, [ldesignmedia.nl](https://ldesignmedia.nl/)
* Author: Gemma Lesterhuis, [LTNC B.V.](https://ltnc.nl/)
* Min. required: Moodle 4.3
* Supports PHP: 8.1+

![Moodle403](https://img.shields.io/badge/moodle-4.3-F98012.svg?logo=moodle)
![Moodle404](https://img.shields.io/badge/moodle-4.4-F98012.svg?logo=moodle)
![Moodle405](https://img.shields.io/badge/moodle-4.5-F98012.svg?logo=moodle)
![Moodle500](https://img.shields.io/badge/moodle-5.0-F98012.svg?logo=moodle)
![Moodle501](https://img.shields.io/badge/moodle-5.1-F98012.svg?logo=moodle)
![Moodle502](https://img.shields.io/badge/moodle-5.2-F98012.svg?logo=moodle)
![Moodle503](https://img.shields.io/badge/moodle-5.3-F98012.svg?logo=moodle)

![PHP81](https://img.shields.io/badge/PHP-8.1-777BB4.svg?logo=php)
![PHP82](https://img.shields.io/badge/PHP-8.2-777BB4.svg?logo=php)

![Privacy-friendly](https://img.shields.io/badge/Privacy-friendly-brightgreen.svg)

## Screens
![10 27 2018-12 40](https://github.com/Lesterhuis-Training-en-Consultancy/moodle-block-user_favorites/assets/995760/2f2c2157-dbfa-4a17-9c5b-cd77ba55070c)

## List of features
- Using external AJAX requests for saving, loading and ordering user favourites.
- Using mustache templates.
- Fast and easy to work with.
- Marks current page in favorites if exists.
- Allow marking as favorite the url link with `#hash`.
- Make use of external API web services as in the tracker MDL-76583.

## Installation
1. Copy this plugin to the `blocks/user_favorites` folder on the server
2. Login as administrator
3. Go to Site Administrator > Notification
4. Install the plugin

## Moodle Marketplace releases

1. Bump the numeric build in `version.php` and set `$plugin->release = '5.3.0';`, using the actual release number.
2. Merge the version update into `main` after CI passes. Publish a GitHub Release from that commit with the matching tag, for example `v5.3.0`.
3. Check the **Release to Moodle Marketplace** workflow and confirm the new version on the [User Favorites Marketplace listing](https://marketplace.moodle.com/plugins/block_user_favorites/versions).

The workflow uses the `MOODLE_MARKETPLACE_TOKEN` Actions secret and takes its release notes from the GitHub Release. To retry a failed submission, run the workflow manually with the existing tag.

## Security

If you discover any security related issues, please email [luuk@ldesignmedia.nl](mailto:luuk@ldesignmedia.nl) instead of using the issue tracker.

## License

The GNU GENERAL PUBLIC LICENSE. Please see [License File](LICENSE) for more information.

## Contributing

Contributions are welcome and will be fully credited. We accept contributions via Pull Requests on Github.

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for a full list of changes.
