/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{ts,tsx}'],
  theme: {
    extend: {
      colors: {
        lp: {
          bg: '#F6F5F1',
          surface: '#FFFFFF',
          muted: '#EFEDE7',
          border: '#E2DFD7',
          borderStrong: '#CBC6B9',
          primary: '#264D47',
          primarySoft: '#E6EFEC',
          primaryHover: '#1D3B36',
          ink: '#1C242B',
          inkSecondary: '#5C6770',
          inkTertiary: '#838E96',
          riskLow: '#2E7D5B',
          riskMod: '#B2741A',
          riskHigh: '#B85020',
          riskCrit: '#9E3434',
          water: '#3E7891',
          noticeBg: '#F7F2E8',
          noticeBorder: '#E4D6BC',
          noticeText: '#755522',
        },
      },
      fontFamily: {
        sans: ['Inter', 'system-ui', '-apple-system', 'Segoe UI', 'Roboto', 'sans-serif'],
      },
    },
  },
  plugins: [],
};
