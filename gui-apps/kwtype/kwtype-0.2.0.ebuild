# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit meson xdg

DESCRIPTION="Virtual keyboard input tool for KDE Plasma Wayland (wtype for KWin)"
HOMEPAGE="https://github.com/sarahmeow86/KWtype"
SRC_URI="https://github.com/sarahmeow86/KWtype/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/KWtype-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-libs/wayland
	dev-qt/qtbase:6[dbus]
	kde-plasma/kwayland:6
	x11-libs/libxkbcommon
"
RDEPEND="${DEPEND}"
BDEPEND="
	dev-qt/qtbase:6
	virtual/pkgconfig
"

pkg_postinst() {
	xdg_pkg_postinst

	if [[ -z ${REPLACING_VERSIONS} ]]; then
		elog "KWtype types characters missing from your keyboard layouts with Caps Lock"
		elog "or dead keys when the layout allows it. Adding your language's layout"
		elog "alongside US in System Settings > Keyboard > Layouts gives it the most"
		elog "keys to work with; KWtype switches between layouts automatically."
	fi
}
