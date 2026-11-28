import { defineConfig } from 'vitepress'

// The public page of GCV Staff Attendance (حضور الموظفين): download, installation and a short user guide.
// Arabic first (the secretaries' language), English at /en/. Published to GitHub Pages from this repository.
const repo = 'https://github.com/Gaza-children-village/GCV-Schooldesk-releases'
const latest = `${repo}/releases/latest`

export default defineConfig({
  base: '/GCV-Schooldesk-releases/',
  cleanUrls: true,
  // Files under docs/public/it are served as they are (the IT script and the root certificate).
  ignoreDeadLinks: [/^\/it\//],
  lastUpdated: true,
  head: [['link', { rel: 'icon', type: 'image/png', href: '/GCV-Schooldesk-releases/brand/GCV-BLUE.png' }]],
  themeConfig: {
    logo: '/brand/GCV-BLUE.png',
    socialLinks: [{ icon: 'github', link: repo }],
  },
  locales: {
    root: {
      label: 'العربية',
      lang: 'ar',
      dir: 'rtl',
      title: 'حضور الموظفين',
      description: 'تطبيق حضور الموظفين لقرية أطفال غزة: التنزيل والتثبيت ودليل الاستخدام.',
      themeConfig: {
        siteTitle: 'حضور الموظفين',
        nav: [
          { text: 'التنزيل والتثبيت', link: '/install' },
          { text: 'دليل الاستخدام', link: '/guide/' },
          { text: 'أحدث إصدار', link: latest },
        ],
        sidebar: {
          '/': [
            { text: 'البداية', items: [
              { text: 'التنزيل والتثبيت', link: '/install' },
            ] },
            { text: 'دليل الاستخدام', items: [
              { text: 'نظرة عامة', link: '/guide/' },
              { text: 'تسجيل الدخول', link: '/guide/sign-in' },
              { text: 'تسجيل الحضور', link: '/guide/attendance' },
              { text: 'الموظفون ورموز QR', link: '/guide/staff' },
              { text: 'التقارير', link: '/guide/reports' },
              { text: 'المزامنة مع النظام المركزي', link: '/guide/sync' },
              { text: 'أدوات Excel والبحث بالهوية', link: '/guide/excel' },
              { text: 'حل المشكلات', link: '/guide/troubleshooting' },
            ] },
          ],
        },
        outline: { label: 'في هذه الصفحة' },
        docFooter: { prev: 'السابق', next: 'التالي' },
        lastUpdated: { text: 'آخر تحديث' },
        darkModeSwitchLabel: 'المظهر',
        lightModeSwitchTitle: 'الوضع الفاتح',
        darkModeSwitchTitle: 'الوضع الداكن',
        sidebarMenuLabel: 'القائمة',
        returnToTopLabel: 'العودة للأعلى',
        langMenuLabel: 'اللغة',
        notFound: { title: 'الصفحة غير موجودة', quote: 'لم نجد هذه الصفحة.', linkText: 'العودة إلى الرئيسية' },
        footer: { message: 'قرية أطفال غزة — قسم تكنولوجيا المعلومات' },
      },
    },
    en: {
      label: 'English',
      lang: 'en',
      dir: 'ltr',
      title: 'Staff Attendance',
      description: 'Gaza Children Village Staff Attendance: download, installation and user guide.',
      themeConfig: {
        siteTitle: 'Staff Attendance',
        nav: [
          { text: 'Download & install', link: '/en/install' },
          { text: 'User guide', link: '/en/guide/' },
          { text: 'Latest release', link: latest },
        ],
        sidebar: {
          '/en/': [
            { text: 'Getting started', items: [
              { text: 'Download & install', link: '/en/install' },
            ] },
            { text: 'User guide', items: [
              { text: 'Overview', link: '/en/guide/' },
              { text: 'Signing in', link: '/en/guide/sign-in' },
              { text: 'Recording attendance', link: '/en/guide/attendance' },
              { text: 'Staff & QR cards', link: '/en/guide/staff' },
              { text: 'Reports', link: '/en/guide/reports' },
              { text: 'Sync with central', link: '/en/guide/sync' },
              { text: 'Excel tools & ID lookup', link: '/en/guide/excel' },
              { text: 'Troubleshooting', link: '/en/guide/troubleshooting' },
            ] },
          ],
        },
        footer: { message: 'Gaza Children Village — IT department' },
      },
    },
  },
})
