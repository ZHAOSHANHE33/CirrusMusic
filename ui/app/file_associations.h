#pragma once

namespace cirrus::ui
{
// 音频文件的关联（Windows：当前用户的 HKCU\Software\Classes；其他平台什么也不做）。
namespace FileAssociations
{
// Points this user's audio extensions at Cirrus (or removes them again). Only keys whose
// value is ours are removed, so switching it off never clears an association someone else
// set; Windows may still ask the user to confirm a default-app change, which is fine.
void apply(bool enabled);
} // namespace FileAssociations
} // namespace cirrus::ui
