# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# Arm 64-bit installer
# Arm64 was introduced at ver. 8.0
# ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
{% load_yaml as versions -%}
- '8.9.9.1'
- '8.9.9'
- '8.9.8.1'
- '8.9.8'
- '8.9.7'
- '8.9.6.4'
- '8.9.6.2'
- '8.9.6.1'
- '8.9.6'
- '8.9.5'
- '8.9.4'
- '8.9.3'
- '8.9.2'
- '8.9.1'
- '8.9'
- '8.8.9'
- '8.8.8'
- '8.8.7'
- '8.8.6'
- '8.8.5'
- '8.8.3'
- '8.8.2'
- '8.8.1'
- '8.8'
- '8.7.9'
- '8.7.8'
- '8.7.7'
- '8.7.6'
- '8.7.5'
- '8.7.4'
- '8.7.3'
- '8.7.2'
- '8.7.1'
- '8.7'
- '8.6.9'
- '8.6.8'
- '8.6.7'
- '8.6.6'
- '8.6.5'
- '8.6.4'
- '8.6.2'
- '8.6.1'
- '8.6'
- '8.5.8'
- '8.5.7'
- '8.5.6'
- '8.5.4'
- '8.5.3'
- '8.5.2'
- '8.5.1'
- '8.5'
- '8.4.9'
- '8.4.8'
- '8.4.7'
- '8.4.6'
- '8.4.5'
- '8.4.4'
- '8.4.3'
- '8.4.2'
- '8.4.1'
- '8.4'
- '8.3.3'
- '8.3.2'
- '8.3.1'
- '8.3'
- '8.2.1'
- '8.2'
- '8.1.9.3'
- '8.1.9.2'
- '8.1.9.1'
- '8.1.9'
- '8.1.8'
- '8.1.7'
- '8.1.6'
- '8.1.5'
- '8.1.4'
- '8.1.3'
- '8.1.2'
- '8.1.1'
- '8.1'
- '8.0'
{% endload -%}
{% load_yaml as versions_removed -%}
- '8.8.4'
- '8.6.3'
- '8.5.5'
{% endload -%}
{% if grains['cpuarch'] == 'ARM64' %}
npp_arm64:
  {%- for version in versions %}
  '{{ version }}':
    full_name: 'Notepad++ (ARM 64-bit)'
    installer: 'https://github.com/notepad-plus-plus/notepad-plus-plus/releases/download/v{{ version }}/npp.{{ version }}.Installer.arm64.exe'
    install_flags: '/S'
    uninstaller: '%ProgramFiles%\Notepad++\uninstall.exe'
    uninstall_flags: '/S'
    msiexec: False
    locale: en_US
    reboot: False
  {%- endfor %}
# Remove Only versions, no assets available
  {%- for version in versions_removed %}
  '{{ version }}':
    skip_urltest: True
    full_name: 'Notepad++ (ARM 64-bit)'
    uninstaller: '%ProgramFiles%\Notepad++\uninstall.exe'
    uninstall_flags: '/S'
    msiexec: False
    locale: en_US
    reboot: False
  {%- endfor %}
{% endif %}
