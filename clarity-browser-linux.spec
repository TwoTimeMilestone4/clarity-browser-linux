Name:           clarity-browser-linux
Version:        1.1.1
Release:        2%{?dist}
Summary:        Launcher for the Clarity Browser Android app via Waydroid
License:        Apache-2.0
URL:            https://github.com/CarlMaxwell/Clarity-Browser
Source0:        clarity-browser
Source1:        clarity-browser.desktop
Source2:        clarity-browser.png
Source3:        LICENSE
Source4:        README.md
BuildArch:      noarch

Requires:       waydroid
Requires:       bash
Requires:       curl
Requires:       python3
Recommends:     /usr/bin/notify-send

%description
Unofficial launcher that downloads the Clarity Browser APK from its GitHub
releases on first run, installs it into Waydroid and starts it.
The APK is not part of this package.

%prep
cp %{SOURCE3} %{SOURCE4} .

%build

%install
install -Dpm0755 %{SOURCE0} %{buildroot}%{_bindir}/clarity-browser
install -Dpm0644 %{SOURCE1} %{buildroot}%{_datadir}/applications/clarity-browser.desktop
install -Dpm0644 %{SOURCE2} %{buildroot}%{_datadir}/icons/hicolor/512x512/apps/clarity-browser.png

%files
%license LICENSE
%doc README.md
%{_bindir}/clarity-browser
%{_datadir}/applications/clarity-browser.desktop
%{_datadir}/icons/hicolor/512x512/apps/clarity-browser.png

%changelog
* Thu Dec 31 2026 clarity-browser-linux packager <packager@localhost> - 1.1.1-2
- Open in its own window by default

* Thu Dec 31 2026 clarity-browser-linux packager <packager@localhost> - 1.1.1-1
- Match upstream Clarity Browser 1.1.1
- Add README

* Thu Dec 31 2026 clarity-browser-linux packager <packager@localhost> - 0.1.0-1
- Initial package
