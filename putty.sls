{% load_yaml as versions -%}
# renovate: datasource=custom.putty depName=putty
- '0.85'
- '0.84'
- '0.83'
- '0.82'
- '0.81'
- '0.80'
- '0.79'
- '0.78'
- '0.77'
- '0.76'
- '0.75'
- '0.74'
- '0.73'
- '0.72'
- '0.71'
- '0.70'
- '0.69'
- '0.68'
{% endload -%}

{% load_yaml as old_versions -%}
- '0.67'
- '0.66'
- '0.65'
- '0.64'
{% endload -%}

{% set cpuarch = grains["cpuarch"] -%}
{% set arch = {
    "AMD64": {"dir": "w64", "suffix": "-64bit", "name": " (64-bit)"},
    "ARM64": {"dir": "wa64", "suffix": "-arm64", "name": " (64-bit Arm)"},
    "x86":   {"dir": "w32", "suffix": "",       "name": ""},
}[cpuarch] -%}
{% set PROGRAM_FILES = "%ProgramFiles(x86)%" if cpuarch == "AMD64" else "%ProgramFiles%" -%}

putty:
{%- for version in versions %}
{%-   if cpuarch != "ARM64" or (version.split(".")[1] | int) >= 71 %}
  '{{ version }}.0.0':
    full_name: PuTTY release {{ version }}{{ arch.name }}
    installer: https://the.earth.li/~sgtatham/putty/{{ version }}/{{ arch.dir }}/putty{{ arch.suffix }}-{{ version }}-installer.msi
    install_flags: /qn
    uninstall_flags: /qn
    msiexec: true
{%-   endif %}
{%- endfor %}
{%- if cpuarch != "ARM64" %}
{%-   for version in old_versions %}
  '{{ version }}':
    full_name: PuTTY release {{ version }}
    installer: https://the.earth.li/~sgtatham/putty/{{ version }}/x86/putty-{{ version }}-installer.exe
    install_flags: /SP- /verysilent /norestart
    uninstaller: '{{ PROGRAM_FILES }}\PuTTY\unins000.exe'
    uninstall_flags: /SP- /silent /verysilent /suppressmsgboxes /norestart /UNINSTMODE
{%-   endfor %}
{%- endif %}
