Name:           count-files
Version:        1.0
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
A Bash script that counts the number of regular files
in a directory (/etc by default), excluding directories
and symbolic links.

%prep
%setup -q

%install
mkdir -p %{buildroot}%{_bindir}
install -m 755 count_files.sh %{buildroot}%{_bindir}/count_files

%files
%{_bindir}/count_files

%changelog
* Mon Dec 21 2026 Valeria Maniako <maniakovalery@gmail.com> - 1.0-1
- Initial package release
