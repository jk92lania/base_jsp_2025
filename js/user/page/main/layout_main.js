

document.addEventListener('DOMContentLoaded', () => {
    /* #VISUAL SLIDE */
    const autoplayDelay = 3000;

    const swiperVisual = new Swiper('.swiper.swiper-visual', {
        slidePerView: 1,
        autoplay: {
            delay: autoplayDelay,
        },
        loop: true,
        navigation: {
            prevEl: '.swiper-visual-controller .btn-prev',
            nextEl: '.swiper-visual-controller .btn-next',
        },
        pagination: {
            el: '.swiper-visual-pagination',
            type: 'custom',
            renderCustom: function(swiper, current, total) {
                let html = '';

                for(let i = 1; i <= total; i++) {
                    const isCurrent = i == current ? 'active' : '';
                    let htmlNum = `
                    <li class="${isCurrent}">
                        <div class="txt">${String(i).padStart(2, '0')}</div>
                        <div class="progressbar-wrap">
                            <progress  name="" id="" class="progressbar" value="0" max="100">0%</progress>
                        </div>
                    </li>`;
                    html += htmlNum;
                }
                
                return html;
            },
        },
        on: {
            init: function(swiper){
            },
            autoplayTimeLeft: function(swiper, timeLeft, percentage){
                const bars = document.querySelectorAll('.active progress.progressbar');
                bars.forEach( bar => {
                    bar.value = percentage * 100;
                })
            }
        }
    })


    const btnsPlay = document.querySelectorAll('.swiper-visual-controller .btn-play');
    btnsPlay.forEach( btnPlay => {
        btnPlay.addEventListener('click', function(){
            console.log('status' + swiperVisual.autoplay.running);
            console.log('status' + swiperVisual.autoplay.paused);
            if(swiperVisual.autoplay.running && !swiperVisual.autoplay.paused) {
                console.log('status' + swiperVisual.autoplay.running);
                swiperVisual.autoplay.pause();
            }
            else if(swiperVisual.autoplay.paused) {
                console.log('status' + swiperVisual.autoplay.paused);
                swiperVisual.autoplay.resume();
            }
            else {
                swiperVisual.autoplay.resume();
            }
        })
    })
    /* END VISUAL SLIDE */


    
})