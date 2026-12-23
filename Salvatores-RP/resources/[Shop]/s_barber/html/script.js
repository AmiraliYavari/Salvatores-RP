var clientId
var currentItem
var prices
var CustomNames = {}
var currentValue = {
    ["hair_1"]: {min: 0, value: 0, max: 0},
    ["hair_2"]: {min: 0, value: 0, max: 0},
    ["hair_color_1"]: {min: 0, value: 0, max: 0},
    ["hair_color_2"]: {min: 0, value: 0, max: 0},
    ["beard_1"]: {min: 0, value: 0, max: 0},
    ["beard_2"]: {min: 0, value: 0, max: 0},
    ["eye_color"]: {min: 0, value: 0, max: 0},
    ["eyebrows_1"]: {min: 0, value: 0, max: 0},
    ["eyebrows_2"]: {min: 0, value: 0, max: 0},
    ["eyebrows_3"]: {min: 0, value: 0, max: 0},
    ["makeup_1"]: {min: 0, value: 0, max: 0},
    ["makeup_2"]: {min: 0, value: 0, max: 0},
    ["makeup_3"]: {min: 0, value: 0, max: 0},
    ["makeup_4"]: {min: 0, value: 0, max: 0},
    ["lipstick_1"]: {min: 0, value: 0, max: 0},
    ["lipstick_2"]: {min: 0, value: 0, max: 0},
    ["lipstick_3"]: {min: 0, value: 0, max: 0},
}

window.addEventListener('message', function(event){
    var item = event.data;
    if (item.action == "show") {
        $("body").css("display", "block")
        for (const [key, value] of Object.entries(item.data)) {
            if (currentValue[key]) {
                currentValue[key] = {
                    value: value.value,
                    min: value.min,
                    max: value.max
                }
            }
        }
        if (item.Makeup) {
            $(".makeup_circle").css("display", "block")
        }
        if (item.Others) {
            $(".others_circle").css("display", "block")
        }
        if (item.clientId) {
            clientId = item.clientId
        }
        if (item.prices) {
            prices = item.prices
        }
        CustomNames = item.CustomNames
    }
    if (item.action == "hide") {
        $("body").css("display", "none")
    }
    if (item.action == "openAgain") {
        $("body").css("display", "block")
    }
});

$("#hair").click(function() {
    if (clientId) {
        $.post('https://s_barber/switchCategory', JSON.stringify({clientId: clientId}));
    } else {
        currentItem = "hair"
        $("#currentPrice").html(`<b>${prices["hair"]}$</b>`)
        $.post('https://s_barber/switchCategory', JSON.stringify({}))
    }
    $("#panel").empty()
    $("#panel").append(`
        <div class="position:absolute;height:60%;">
            <div style="width: 92%;margin-left: auto;margin-right: auto;margin-top: 5%;height: 45%;background-color: rgb(25, 25, 25);border-radius: 12px;">
                <div style="display: inline-flex;margin: 10px;">
                    <div style="margin-right: 15px;width:31%">
                        <p style="font-family: 'Montserrat', sans-serif;text-align:left;color: #dededef9;font-size:15px">${translate.hair_style}<span class="itemLabel" id="name-hair_1">ㅤ</span></p>
                        <div style="display: inline-flex;margin-bottom: 10px;width: 101%;justify-content: space-evenly;">
                            <button onclick="previous('hair_1')" id="minus" style="width: 33px;height: 33px;background-color: #727272;border-radius: 6px;color: #fff;font-size: 23px;border: none;">
                                <i class="fa-solid fa-caret-left"></i>
                            </button>
                            <p id="current-hair_1" style="font-family: 'Montserrat', sans-serif;font-size: 20px;color: #dededef9;margin-left: 18px;margin-right: 18px;">${currentValue["hair_1"].value}</p>
                            <button onclick="next('hair_1')" id="plus" style="width: 33px;height: 33px;background-color: #727272;border-radius: 6px;color: #fff;font-size: 23px;border: none;">
                                <i class="fa-solid fa-caret-right"></i>
                            </button>
                        </div>
                    </div>
                    <div style="width:66%">
                        <p style="color: #dededef9;font-size: 20px;line-height: 0px;margin-top: 13px;font-family: 'Montserrat', sans-serif;text-align: left; margin-left: 3px;">${translate.hair_color}</p>
                        <div style="display: flex;flex-wrap: wrap;width: 101%;">
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 0)" style="background: #060606;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 1)" style="background: #131313;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 2)" style="background: #303230;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 3)" style="background: #1e0f0a;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 4)" style="background: #4e2a1d;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 5)" style="background: #90543d;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 6)" style="background: #EDC87D;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 7)" style="background: #F5D38F;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 8)" style="background: #F7D99D;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 9)" style="background: #FCE3B2;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 10)" style="background: #c5b495;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 11)" style="background: #dfcdac;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 12)" style="background: #F9E5BF;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 13)" style="background: #e3c48a;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 14)" style="background: #ebd09d;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 15)" style="background: #f6e3c0;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 16)" style="background: #8e8370;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 17)" style="background: #A4530B;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 18)" style="background: #EA3C11;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 19)" style="background: #620000;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 20)" style="background: #8d0000;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 21)" style="background: #ff0505;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 22)" style="background: #ff4242;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 23)" style="background: #ff5c26;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 24)" style="background: #F58159;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 25)" style="background: #ac5c41;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 26)" style="background: #AFABAA;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 27)" style="background: #BCB9B8;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 28)" style="background: #E6E6E6;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 29)" style="background: #FFFFFF;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 30)" style="background: #533c67;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 31)" style="background: #82619f;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 32)" style="background: #7f3286;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 33)" style="background: #ff0ae7;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 34)" style="background: #ff0357;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 35)" style="background: #ff9bcb;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 36)" style="background: #22b1a1;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 37)" style="background: #1e7590;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 38)" style="background: #2231ff;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 39)" style="background: #1def55;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 40)" style="background: #068d60;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 41)" style="background: #154e60;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 42)" style="background: #a0f742;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_1', 43)" style="background: #47F225;"></div>
                        </div>
                    </div>
                </div>
            </div>
            <div style="width: 92%;margin-left: auto;margin-right: auto;margin-top: 5%;height: 45%;background-color: rgb(25, 25, 25);border-radius: 12px;">
                <div style="display: inline-flex;margin: 10px;">
                    <div style="margin-right: 15px;width:31%">
                        <p style="font-family: 'Montserrat', sans-serif;text-align:left;color: #dededef9;font-size:15px;">${translate.hair_style2}</p>
                        <div style="display: inline-flex;margin-bottom: 10px;width: 100%;justify-content: space-evenly;">
                            <button onclick="previous('hair_2')" id="minus" style="width: 33px;height: 33px;background-color: #727272;border-radius: 6px;color: #fff;font-size: 23px;border: none;">
                                <i class="fa-solid fa-caret-left"></i>
                            </button>
                            <p id="current-hair_2" style="font-family: 'Montserrat', sans-serif;font-size: 20px;color: #dededef9;margin-left: 18px;margin-right: 18px;">${currentValue["hair_2"].value}</p>
                            <button onclick="next('hair_2')" id="plus" style="width: 33px;height: 33px;background-color: #727272;border-radius: 6px;color: #fff;font-size: 23px;border: none;">
                                <i class="fa-solid fa-caret-right"></i>
                            </button>
                        </div>
                    </div>
                    <div style="width:66%">
                        <p style="color: #dededef9;font-size: 20px;line-height: 0px;margin-top: 13px;font-family: 'Montserrat', sans-serif;text-align: left; margin-left: 3px;">${translate.hair_color2}<span class="itemLabel" id="name-hair_2">ㅤ</span></p>
                        <div style="display: flex;flex-wrap: wrap;width: 101%;">
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 0)"  style="background: #060606;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 1)"  style="background: #131313;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 2)"  style="background: #303230;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 3)"  style="background: #1e0f0a;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 4)"  style="background: #4e2a1d;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 5)"  style="background: #90543d;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 6)"  style="background: #EDC87D;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 7)"  style="background: #F5D38F;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 8)"  style="background: #F7D99D;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 9)" style="background: #FCE3B2;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 10)" style="background: #c5b495;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 11)" style="background: #dfcdac;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 12)" style="background: #F9E5BF;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 13)" style="background: #e3c48a;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 14)" style="background: #ebd09d;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 15)" style="background: #f6e3c0;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 16)" style="background: #8e8370;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 17)" style="background: #A4530B;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 18)" style="background: #EA3C11;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 19)" style="background: #620000;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 20)" style="background: #8d0000;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 21)" style="background: #ff0505;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 22)" style="background: #ff4242;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 23)" style="background: #ff5c26;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 24)" style="background: #F58159;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 25)" style="background: #ac5c41;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 26)" style="background: #AFABAA;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 27)" style="background: #BCB9B8;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 28)" style="background: #E6E6E6;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 29)" style="background: #FFFFFF;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 30)" style="background: #533c67;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 31)" style="background: #82619f;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 32)" style="background: #7f3286;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 33)" style="background: #ff0ae7;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 34)" style="background: #ff0357;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 35)" style="background: #ff9bcb;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 36)" style="background: #22b1a1;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 37)" style="background: #1e7590;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 38)" style="background: #2231ff;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 39)" style="background: #1def55;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 40)" style="background: #068d60;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 41)" style="background: #154e60;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 42)" style="background: #a0f742;"></div>
                            <div class="colour-selection" onclick="changeColor('hair_color_2', 43)" style="background: #47F225;"></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    `)
})

// $("#eye").click(function() {
//     if (clientId) {
//         $.post('https://s_barber/switchCategory', JSON.stringify({clientId: clientId}));
//     } else {
//         currentItem = "eye"
//         $("#currentPrice").html(`<b>${prices["eye"]}$</b>`)
//         $.post('https://s_barber/switchCategory', JSON.stringify({}))
//     }
//     $("#panel").empty()
//     $("#panel").append(`
//         <div class="position:absolute;height:60%;">
//             <div style="width: 92%;margin-left: auto;margin-right: auto;margin-top: 5%;height: 45%;background-color: rgb(25, 25, 25);border-radius: 12px;">
//                 <div style="display: inline-flex;margin: 10px;">
//                     <div style="width:100%">
//                         <p style="color: #dededef9;font-size: 20px;line-height: 0px;margin-top: 13px;font-family: 'Montserrat', sans-serif;text-align: left; margin-left: 3px;">${translate.eye_colors}</p>
//                         <div style="display: flex;flex-wrap: wrap;width: 101%;">
//                             <div class="colour-selection" onclick="changeColor('eye_color', 0)" style="background: #0d3b14;"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 1)" style="background: #196e26;"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 2)" style="background: #4e7c8a;"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 3)" style="background: #154775;"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 4)" style="background: #735139;"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 5)" style="background: #2e1f14;"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 6)" style="background: #915f3a;"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 7)" style="background: #454545;"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 8)" style="background: #7d7d7d;"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 9)" style="background: #a74cb5;"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 10)" style="background: #c2ae2b;"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 11)" style="background: #772bc2;"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 12)" style="background: #09080a;"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 13)" style="background: #615e63;"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 14)" style="background: #cfca4c;"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 15)" style="background: linear-gradient(45deg, #fff608 50%, #080808 50%);"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 16)" style="background: linear-gradient(45deg, #fff 10%, #000 20%, #000 30%, #fff 30%, #fff 40%, #000 40%, #000 50%, #fff 50%, #fff 60%, #000 60%, #000 70%, #fff 70%, #fff 80%, #000 90%);"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 17)" style="background: #fff"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 18)" style="background: linear-gradient(45deg, #47bef5 45%, #ff8a14 55%);"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 19)" style="background: linear-gradient(90deg, #fff, #000 40%, #000 60%, #fff);"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 20)" style="background: radial-gradient(black 30%, white 40%, red 50%);"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 21)" style="background: linear-gradient(90deg, #12db15 30%, #000 33%, #000 66%, #12db15 70%"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 22)" style="background: linear-gradient(90deg, #db5512 30%, #000 33%, #000 66%, #db5512 70%"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 23)" style="background: linear-gradient(90deg, #126cdb 30%, #000 33%, #000 66%, #126cdb 70%"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 24)" style="background: linear-gradient(0deg, #dbae32 30%, #000 33%, #000 66%, #dbae32 70%"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 25)" style="background: radial-gradient(black 30%, #ffdf0d 35%);"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 26)" style="background: black;"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 27)" style="background: radial-gradient(black 30%, red 35%);"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 28)" style="background: radial-gradient(#0daeff 30%, red 35%);"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 29)" style="background: radial-gradient(black 30%, #0daeff 35%);"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 30)" style="background: radial-gradient(black 30%, white 35%, red 120%);"></div>
//                             <div class="colour-selection" onclick="changeColor('eye_color', 31)" style="background: radial-gradient(#d6d6d6 30%, white 35%);"></div>
//                         </div>
//                     </div>
//                 </div>
//             </div>
//             <div style="width: 92%;margin-left: auto;margin-right: auto;margin-top: 5%;height: 45%;background-color: rgb(25, 25, 25);border-radius: 12px;">
//                 <div style="display: inline-flex;margin: 10px;">
//                     <div style="margin-right: 15px;width:31%">
//                         <p style="font-family: 'Montserrat', sans-serif;text-align:left;color: #dededef9;font-size:15px">${translate.eyebrows_style}<span class="itemLabel" id="name-eyebrows_1">ㅤ</span></p>
//                         <div style="display: inline-flex;margin-bottom: 10px;width: 101%;justify-content: space-evenly;">
//                             <button onclick="previous('eyebrows_1')" id="minus" style="width: 33px;height: 33px;background-color: #727272;border-radius: 6px;color: #fff;font-size: 23px;border: none;">
//                                 <i class="fa-solid fa-caret-left"></i>
//                             </button>
//                             <p id="current-eyebrows_1" style="font-family: 'Montserrat', sans-serif;font-size: 20px;color: #dededef9;margin-left: 18px;margin-right: 18px;">${currentValue["eyebrows_1"].value}</p>
//                             <button onclick="next('eyebrows_1')" id="plus" style="width: 33px;height: 33px;background-color: #727272;border-radius: 6px;color: #fff;font-size: 23px;border: none;">
//                                 <i class="fa-solid fa-caret-right"></i>
//                             </button>
//                         </div>
//                         <p style="font-family: 'Montserrat', sans-serif;text-align:left;color: #dededef9;margin-bottom: -1px; font-size:15px;">${translate.eyebrows_opacity}</p>
//                         <input type="range" min="1" max="50" value="1" class="slider" id="eyebrows_2" onmousemove="changeRange('eyebrows_2')">
//                     </div>
//                     <div style="width:66%">
//                         <p style="color: #dededef9;font-size: 20px;line-height: 0px;margin-top: 13px;font-family: 'Montserrat', sans-serif;text-align: left; margin-left: 3px;">${translate.eyebrows_color}</p>
//                         <div style="display: flex;flex-wrap: wrap;width: 101%;">
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 0)" style="background: #1c1f20;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 1)" style="background: #282a2c;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 2)" style="background: #35261c;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 3)" style="background: #4b321f;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 4)" style="background: #5b3b24;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 5)" style="background: #6c4c36;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 6)" style="background: #6b4f3a;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 7)" style="background: #755c44;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 8)" style="background: #7e684d;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 9)" style="background: #99815d;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 10)" style="background: #a69369;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 11)" style="background: #d5b97b;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 12)" style="background: #d9c38c;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 13)" style="background: #a07f59;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 14)" style="background: #85503a;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 15)" style="background: #62120d;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 16)" style="background: #650e0b;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 17)" style="background: #7c140e;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 18)" style="background: #a02e18;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 19)" style="background: #b44a27;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 20)" style="background: #a2512f;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 21)" style="background: #ab4e2a;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 22)" style="background: #a9aaab;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 23)" style="background: #c5c5c5;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 24)" style="background: #473955;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 25)" style="background: #5a3f6b;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 26)" style="background: #763c77;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 27)" style="background: #ee74e4;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 28)" style="background: #e94b93;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 29)" style="background: #f399bb;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 30)" style="background: #04959f;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 31)" style="background: #035f85;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 32)" style="background: #023a73;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 33)" style="background: #175c55;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 34)" style="background: #b5bf34;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 35)" style="background: #6fa90a;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 36)" style="background: #439d12;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 37)" style="background: #ddb858;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 38)" style="background: #e69102;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 39)" style="background: #f28831;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 40)" style="background: #fb8058;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 41)" style="background: #d1593c;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 42)" style="background: #ac0903;"></div>
//                             <div class="colour-selection" onclick="changeColor('eyebrows_3', 43)" style="background: #870302;"></div>
//                         </div>
//                     </div>
//                 </div>
//             </div>
//         </div>
//     `)
// })

$("#beard").click(function() {
    if (clientId) {
        $.post('https://s_barber/switchCategory', JSON.stringify({clientId: clientId}));
    } else {
        currentItem = "beard"
        $("#currentPrice").html(`<b>${prices["beard"]}$</b>`)
        $.post('https://s_barber/switchCategory', JSON.stringify({}))
    }
    $("#panel").empty()
    $("#panel").append(`
        <div class="position:absolute;height:60%;">
            <div style="width: 92%;margin-left: auto;margin-right: auto;margin-top: 5%;height: 45%;background-color: rgb(25, 25, 25);border-radius: 12px;">
                <div style="display: inline-flex;margin: 10px;">
                    <div style="margin-right: 15px;width:31%">
                        <p style="font-family: 'Montserrat', sans-serif;text-align:left;color: #dededef9;font-size:15px">${translate.beard_style}<span class="itemLabel" id="name-beard_1">ㅤ</span></p>
                        <div style="display: inline-flex;margin-bottom: 10px;width: 101%;justify-content: space-evenly;">
                            <button onclick="previous('beard_1')" id="minus" style="width: 33px;height: 33px;background-color: #727272;border-radius: 6px;color: #fff;font-size: 23px;border: none;">
                                <i class="fa-solid fa-caret-left"></i>
                            </button>
                            <p id="current-beard_1" style="font-family: 'Montserrat', sans-serif;font-size: 20px;color: #dededef9;margin-left: 18px;margin-right: 18px;">${currentValue["beard_1"].value}</p>
                            <button onclick="next('beard_1')" id="plus" style="width: 33px;height: 33px;background-color: #727272;border-radius: 6px;color: #fff;font-size: 23px;border: none;">
                                <i class="fa-solid fa-caret-right"></i>
                            </button>
                        </div>
                        <p style="font-family: 'Montserrat', sans-serif;text-align:left;color: #dededef9;margin-bottom: -1px; font-size:15px;">${translate.beard_opacity}</p>
                        <input type="range" min="0" max="10" value="0" class="slider" id="beard_2" onmousemove="changeRange('beard_2')">
                    </div>
                    <div style="width:66%">
                        <p style="color: #dededef9;font-size: 20px;line-height: 0px;margin-top: 13px;font-family: 'Montserrat', sans-serif;text-align: left; margin-left: 3px;">${translate.beard_colors}</p>
                        <div style="display: flex;flex-wrap: wrap;width: 101%;">
                            <div class="colour-selection" onclick="changeColor('beard_3', 0)" style="background: #1c1f20;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 1)" style="background: #282a2c;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 2)" style="background: #35261c;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 3)" style="background: #4b321f;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 4)" style="background: #5b3b24;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 5)" style="background: #6c4c36;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 6)" style="background: #6b4f3a;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 7)" style="background: #755c44;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 8)" style="background: #7e684d;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 9)" style="background: #99815d;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 10)" style="background: #a69369;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 11)" style="background: #d5b97b;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 12)" style="background: #d9c38c;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 13)" style="background: #a07f59;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 14)" style="background: #85503a;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 15)" style="background: #62120d;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 16)" style="background: #650e0b;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 17)" style="background: #7c140e;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 18)" style="background: #a02e18;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 19)" style="background: #b44a27;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 20)" style="background: #a2512f;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 21)" style="background: #ab4e2a;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 22)" style="background: #a9aaab;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 23)" style="background: #c5c5c5;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 24)" style="background: #473955;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 25)" style="background: #5a3f6b;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 26)" style="background: #763c77;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 27)" style="background: #ee74e4;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 28)" style="background: #e94b93;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 29)" style="background: #f399bb;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 30)" style="background: #04959f;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 31)" style="background: #035f85;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 32)" style="background: #023a73;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 33)" style="background: #175c55;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 34)" style="background: #b5bf34;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 35)" style="background: #6fa90a;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 36)" style="background: #439d12;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 37)" style="background: #ddb858;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 38)" style="background: #e69102;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 39)" style="background: #f28831;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 40)" style="background: #fb8058;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 41)" style="background: #d1593c;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 42)" style="background: #ac0903;"></div>
                            <div class="colour-selection" onclick="changeColor('beard_3', 43)" style="background: #870302;"></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    `)
})

$("#makeup").click(function() {
    if (clientId) {
        $.post('https://s_barber/switchCategory', JSON.stringify({clientId: clientId}));
    } else {
        currentItem = "makeup"
        $("#currentPrice").html(`<b>${prices["makeup"]}$</b>`)
        $.post('https://s_barber/switchCategory', JSON.stringify({}))
    }
    $("#panel").empty()
    $("#panel").append(`
        <div class="position:absolute;height:60%;">
            <div style="width: 92%;margin-left: auto;margin-right: auto;margin-top: 5%;height: 45%;background-color: rgb(25, 25, 25);border-radius: 12px;">
                <div style="display: inline-flex;margin: 10px;">
                    <div style="margin-right: 15px;width:31%">
                        <p style="font-family: 'Montserrat', sans-serif;text-align:left;color: #dededef9;font-size:15px">${translate.makeup_style}<span class="itemLabel" id="name-makeup_1">ㅤ</span></p>
                        <div style="display: inline-flex;margin-bottom: 10px;width: 101%;justify-content: space-evenly;">
                            <button onclick="previous('makeup_1')" id="minus" style="width: 33px;height: 33px;background-color: #727272;border-radius: 6px;color: #fff;font-size: 23px;border: none;">
                                <i class="fa-solid fa-caret-left"></i>
                            </button>
                            <p id="current-makeup_1" style="font-family: 'Montserrat', sans-serif;font-size: 20px;color: #dededef9;margin-left: 18px;margin-right: 18px;">${currentValue["makeup_1"].value}</p>
                            <button onclick="next('makeup_1')" id="plus" style="width: 33px;height: 33px;background-color: #727272;border-radius: 6px;color: #fff;font-size: 23px;border: none;">
                                <i class="fa-solid fa-caret-right"></i>
                            </button>
                        </div>
                        <p style="font-family: 'Montserrat', sans-serif;text-align:left;color: #dededef9;margin-bottom: -1px; font-size:15px;">${translate.makeup_opacity}</p>
                        <input type="range" min="0" max="10" value="0" class="slider" id="makeup_2" onmousemove="changeRange('makeup_2')">
                    </div>
                    <div style="width:66%">
                        <p style="color: #dededef9;font-size: 20px;line-height: 0px;margin-top: 13px;font-family: 'Montserrat', sans-serif;text-align: left; margin-left: 3px;">${translate.makeup_color}</p>
                        <div style="display: flex;flex-wrap: wrap;width: 101%;">
                            <div class="colour-selection" onclick="changeColor('makeup_3', 0)" style="background: #1c1f20;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 1)" style="background: #282a2c;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 2)" style="background: #35261c;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 3)" style="background: #4b321f;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 4)" style="background: #5b3b24;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 5)" style="background: #6c4c36;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 6)" style="background: #6b4f3a;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 7)" style="background: #755c44;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 8)" style="background: #7e684d;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 9)" style="background: #99815d;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 10)" style="background: #a69369;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 11)" style="background: #d5b97b;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 12)" style="background: #d9c38c;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 13)" style="background: #a07f59;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 14)" style="background: #85503a;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 15)" style="background: #62120d;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 16)" style="background: #650e0b;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 17)" style="background: #7c140e;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 18)" style="background: #a02e18;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 19)" style="background: #b44a27;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 20)" style="background: #a2512f;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 21)" style="background: #ab4e2a;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 22)" style="background: #a9aaab;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 23)" style="background: #c5c5c5;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 24)" style="background: #473955;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 25)" style="background: #5a3f6b;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 26)" style="background: #763c77;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 27)" style="background: #ee74e4;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 28)" style="background: #e94b93;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 29)" style="background: #f399bb;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 30)" style="background: #04959f;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 31)" style="background: #035f85;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 32)" style="background: #023a73;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 33)" style="background: #175c55;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 34)" style="background: #b5bf34;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 35)" style="background: #6fa90a;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 36)" style="background: #439d12;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 37)" style="background: #ddb858;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 38)" style="background: #e69102;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 39)" style="background: #f28831;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 40)" style="background: #fb8058;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 41)" style="background: #d1593c;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 42)" style="background: #ac0903;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_3', 43)" style="background: #870302;"></div>
                        </div>
                    </div>
                </div>
            </div>
            <div style="width: 92%;margin-left: auto;margin-right: auto;margin-top: 5%;height: 45%;background-color: rgb(25, 25, 25);border-radius: 12px;">
                <div style="display: inline-flex;margin: 10px;">
                    <div style="width:100%">
                        <p style="color: #dededef9;font-size: 20px;line-height: 0px;margin-top: 13px;font-family: 'Montserrat', sans-serif;text-align: left; margin-left: 3px;">${translate.makeup2_color}</p>
                        <div style="display: flex;flex-wrap: wrap;width: 101%;">
                            <div class="colour-selection" onclick="changeColor('makeup_4', 0)" style="background: #1c1f20;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 1)" style="background: #282a2c;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 2)" style="background: #35261c;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 3)" style="background: #4b321f;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 4)" style="background: #5b3b24;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 5)" style="background: #6c4c36;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 6)" style="background: #6b4f3a;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 7)" style="background: #755c44;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 8)" style="background: #7e684d;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 9)" style="background: #99815d;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 10)" style="background: #a69369;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 11)" style="background: #d5b97b;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 12)" style="background: #d9c38c;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 13)" style="background: #a07f59;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 14)" style="background: #85503a;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 15)" style="background: #62120d;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 16)" style="background: #650e0b;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 17)" style="background: #7c140e;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 18)" style="background: #a02e18;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 19)" style="background: #b44a27;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 20)" style="background: #a2512f;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 21)" style="background: #ab4e2a;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 22)" style="background: #a9aaab;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 23)" style="background: #c5c5c5;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 24)" style="background: #473955;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 25)" style="background: #5a3f6b;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 26)" style="background: #763c77;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 27)" style="background: #ee74e4;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 28)" style="background: #e94b93;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 29)" style="background: #f399bb;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 30)" style="background: #04959f;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 31)" style="background: #035f85;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 32)" style="background: #023a73;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 33)" style="background: #175c55;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 34)" style="background: #b5bf34;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 35)" style="background: #6fa90a;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 36)" style="background: #439d12;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 37)" style="background: #ddb858;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 38)" style="background: #e69102;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 39)" style="background: #f28831;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 40)" style="background: #fb8058;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 41)" style="background: #d1593c;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 42)" style="background: #ac0903;"></div>
                            <div class="colour-selection" onclick="changeColor('makeup_4', 43)" style="background: #870302;"></div>
                        </div>
                    </div>
                </div>
            </div>

            <div style="width: 92%;margin-left: auto;margin-right: auto;margin-top: 5%;height: 45%;background-color: rgb(25, 25, 25);border-radius: 12px;">
                <div style="display: inline-flex;margin: 10px;">
                    <div style="margin-right: 15px;width:31%">
                        <p style="font-family: 'Montserrat', sans-serif;text-align:left;color: #dededef9;font-size:15px">${translate.lipstick_style}<span class="itemLabel" id="name-lipstick_1">ㅤ</span></p>
                        <div style="display: inline-flex;margin-bottom: 10px;width: 101%;justify-content: space-evenly;">
                            <button onclick="previous('lipstick_1')" id="minus" style="width: 33px;height: 33px;background-color: #727272;border-radius: 6px;color: #fff;font-size: 23px;border: none;">
                                <i class="fa-solid fa-caret-left"></i>
                            </button>
                            <p id="current-lipstick_1" style="font-family: 'Montserrat', sans-serif;font-size: 20px;color: #dededef9;margin-left: 18px;margin-right: 18px;">${currentValue["lipstick_1"].value}</p>
                            <button onclick="next('lipstick_1')" id="plus" style="width: 33px;height: 33px;background-color: #727272;border-radius: 6px;color: #fff;font-size: 23px;border: none;">
                                <i class="fa-solid fa-caret-right"></i>
                            </button>
                        </div>
                        <p style="font-family: 'Montserrat', sans-serif;text-align:left;color: #dededef9;margin-bottom: -1px; font-size:15px;">${translate.lipstick_opacity}</p>
                        <input type="range" min="0" max="10" value="0" class="slider" id="lipstick_2" onmousemove="changeRange('lipstick_2')">
                    </div>
                    <div style="width:66%">
                        <p style="color: #dededef9;font-size: 20px;line-height: 0px;margin-top: 13px;font-family: 'Montserrat', sans-serif;text-align: left; margin-left: 3px;">${translate.lipstick_color}</p>
                        <div style="display: flex;flex-wrap: wrap;width: 101%;">
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 0)" style="background: #1c1f20;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 1)" style="background: #282a2c;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 2)" style="background: #35261c;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 3)" style="background: #4b321f;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 4)" style="background: #5b3b24;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 5)" style="background: #6c4c36;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 6)" style="background: #6b4f3a;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 7)" style="background: #755c44;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 8)" style="background: #7e684d;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 9)" style="background: #99815d;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 10)" style="background: #a69369;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 11)" style="background: #d5b97b;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 12)" style="background: #d9c38c;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 13)" style="background: #a07f59;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 14)" style="background: #85503a;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 15)" style="background: #62120d;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 16)" style="background: #650e0b;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 17)" style="background: #7c140e;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 18)" style="background: #a02e18;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 19)" style="background: #b44a27;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 20)" style="background: #a2512f;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 21)" style="background: #ab4e2a;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 22)" style="background: #a9aaab;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 23)" style="background: #c5c5c5;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 24)" style="background: #473955;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 25)" style="background: #5a3f6b;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 26)" style="background: #763c77;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 27)" style="background: #ee74e4;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 28)" style="background: #e94b93;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 29)" style="background: #f399bb;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 30)" style="background: #04959f;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 31)" style="background: #035f85;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 32)" style="background: #023a73;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 33)" style="background: #175c55;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 34)" style="background: #b5bf34;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 35)" style="background: #6fa90a;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 36)" style="background: #439d12;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 37)" style="background: #ddb858;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 38)" style="background: #e69102;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 39)" style="background: #f28831;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 40)" style="background: #fb8058;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 41)" style="background: #d1593c;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 42)" style="background: #ac0903;"></div>
                            <div class="colour-selection" onclick="changeColor('lipstick_3', 43)" style="background: #870302;"></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    `)
})

$("#camrotate").click(function() {
    if (clientId) {
        $.post('https://s_barber/cam', JSON.stringify({clientId: clientId}));
    } else {
        $.post('https://s_barber/cam', JSON.stringify({}));
    }
})

$("#hide").click(function() {
    if (clientId) {
        $.post('https://s_barber/hide', JSON.stringify({clientId: clientId}));
        clientId = undefined
    } else {
        $.post('https://s_barber/hide', JSON.stringify({}));
    }
})

$("#buy").click(function() {
    if (clientId) {
        $.post('https://s_barber/buy', JSON.stringify({clientId: clientId}));
    } else {
        $.post('https://s_barber/buy', JSON.stringify({currentItem: currentItem}));
    }
})

function previous(item) {
    if (currentValue[item].value > currentValue[item].min) {
        currentValue[item].value = currentValue[item].value - 1
    }
    $(`#current-${item}`).html(currentValue[item].value)
    if (CustomNames[item] && CustomNames[item][currentValue[item].value]) {
        $(`#name-${item}`).html(CustomNames[item][currentValue[item].value])
    } else {
        $(`#name-${item}`).html("ㅤ")
    }
    if (clientId) {
        $.post('https://s_barber/change', JSON.stringify({
            type: item,
            new: currentValue[item].value,
            clientId: clientId,
        }));
    } else {
        $.post('https://s_barber/change', JSON.stringify({
            type: item,
            new: currentValue[item].value
        }));
    }
}

function next(item) {
    if (currentValue[item].value < currentValue[item].max) {
        currentValue[item].value = currentValue[item].value + 1
    }
    $(`#current-${item}`).html(currentValue[item].value)
    if (CustomNames[item] && CustomNames[item][currentValue[item].value]) {
        $(`#name-${item}`).html(CustomNames[item][currentValue[item].value])
    } else {
        $(`#name-${item}`).html("ㅤ")
    }
    if (clientId) {
        $.post('https://s_barber/change', JSON.stringify({
            type: item,
            new: currentValue[item].value,
            clientId: clientId,
        }));
    } else {
        $.post('https://s_barber/change', JSON.stringify({
            type: item,
            new: currentValue[item].value
        }));
    }
}

function changeColor(item, dataId) {
    if (clientId) {
        $.post('https://s_barber/change', JSON.stringify({
            type: item,
            new: dataId,
            clientId: clientId,
        }));
    } else {
        $.post('https://s_barber/change', JSON.stringify({
            type: item,
            new: dataId
        }));
    }
    currentValue[item].value = dataId
}

function changeRange(item) {
    let inputValue = $("#" + item).val()
    let result = inputValue
    if (result != currentValue[item].value) {
        if (clientId) {
            $.post('https://s_barber/change', JSON.stringify({
                type: item,
                new: result,
                clientId: clientId,
            }));
        } else {
            $.post('https://s_barber/change', JSON.stringify({
                type: item,
                new: result
            }));
        }
        currentValue[item].value = result
    }
}