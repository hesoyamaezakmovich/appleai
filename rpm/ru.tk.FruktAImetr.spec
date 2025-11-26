Name:       ru.tk.FruktAImetr

%{!?qtc_qmake:%define qtc_qmake %qmake}
%{!?qtc_qmake5:%define qtc_qmake5 %qmake5}
%{!?qtc_make:%define qtc_make make}
%{?qtc_builddir:%define _builddir %qtc_builddir}

Summary:    ФруктAIметр - анализ качества яблок с помощью ИИ
Version:    1.0.0
Release:    1
Group:      Applications/Science
License:    BSD-3-Clause
URL:        https://altlinux.space/auroraos_ai_hackathon
Source0:    %{name}-%{version}.tar.bz2

Requires:   sailfishsilica-qt5 >= 0.10.9
Requires:   qt5-qtmultimedia
BuildRequires:  pkgconfig(sailfishapp) >= 1.0.2
BuildRequires:  pkgconfig(Qt5Core)
BuildRequires:  pkgconfig(Qt5Qml)
BuildRequires:  pkgconfig(Qt5Quick)
BuildRequires:  pkgconfig(Qt5Multimedia)
BuildRequires:  pkgconfig(opencv4)
BuildRequires:  desktop-file-utils

%description
ФруктAIметр - мобильное приложение для анализа качества яблок
с использованием искусственного интеллекта и компьютерного зрения.

Приложение позволяет:
- Делать снимки яблок с камеры устройства
- Загружать изображения из галереи
- Автоматически определять качество яблок
- Классифицировать яблоки на "хорошие", "плохие" и "не яблоко"

%prep
%setup -q -n %{name}-%{version}

%build
%qtc_qmake5 
%qtc_make %{?_smp_mflags}

%install
rm -rf %{buildroot}
%qmake5_install

desktop-file-install --delete-original \
  --dir %{buildroot}%{_datadir}/applications \
   %{buildroot}%{_datadir}/applications/*.desktop

%files
%defattr(-,root,root,-)
%{_bindir}/%{name}
%{_datadir}/%{name}
%{_datadir}/applications/%{name}.desktop
%{_datadir}/icons/hicolor/*/apps/%{name}.png
