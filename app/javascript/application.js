// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

document.addEventListener('turbo:load', () => {
  // すべてのスライダー要素を取得
  const sliders = document.querySelectorAll('.range-slider');

  sliders.forEach(slider => {
    // スライダーが動かされた時の処理
    slider.addEventListener('input', (e) => {
      // 隣にある .range-value クラスの要素を探して、値を書き換える
      const valueDisplay = e.target.parentElement.querySelector('.range-value');
      if (valueDisplay) {
        valueDisplay.textContent = e.target.value;
      }
    });
  });
});