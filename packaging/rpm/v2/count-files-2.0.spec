Name:           count-files
Version:        2.0
Release:        1%{?dist}
Summary:        Script to count regular files in a directory

License:        MIT
URL:            https://github.com/miaaooouu/linux-lab-scripts
Source0:        %{name}-%{version}.tar.gz
BuildArch:      noarch
Requires:       bash
Requires:       coreutils
Requires:       findutils

%description
A Bash script that counts regular files in a directory.
Version 2.0 adds a man page, a configuration file
and a version option.

%prep
%setup -q

%install
mkdir -p %{buildroot}%{_bindir}
mkdir -p %{buildroot}%{_mandir}/man1
mkdir -p %{buildroot}%{_sysconfdir}
install -m 755 count_files.sh %{buildroot}%{_bindir}/count_files
install -m 644 count_files.1 %{buildroot}%{_mandir}/man1/count_files.1
install -m 644 count_files.conf %{buildroot}%{_sysconfdir}/count_files.conf

%pre
echo "count-files: preparing installation"

%post
echo "count-files %{version} installed. Run: count_files -h"

%postun
if [ "$1" -eq 0 ]; then
    echo "count-files: removed"
fi

%files
%{_bindir}/count_files
%{_mandir}/man1/count_files.1*
%config(noreplace) %{_sysconfdir}/count_files.conf

%changelog
* Mon Dec 21 2026 Maniako Valeria <maniakovalery@gmail.com> - 2.0-1
- Add man page, config file, install scripts, -v option
* Mon Dec 21 2026 Maniako Valeria <maniakovalery@gmail.com> - 1.0-1
- Initial package release
