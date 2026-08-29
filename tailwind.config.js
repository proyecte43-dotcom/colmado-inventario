/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{js,jsx}'],
  theme: {
    extend: {
      colors: {
        anil: '#1B2A4A',
        anilclaro: '#28406B',
        mostaza: '#F2B705',
        ladrillo: '#D64545',
        crema: '#F7F3E8',
        pizarra: '#2F3E4D',
        verde: '#3E7C4A',
      },
      fontFamily: {
        display: ['"Archivo Black"', 'sans-serif'],
        body: ['Inter', 'sans-serif'],
      },
    },
  },
  plugins: [],
}
