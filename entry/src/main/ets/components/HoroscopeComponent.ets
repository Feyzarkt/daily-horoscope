import { IHoroscope } from '../model/Horoscope'

@Component
export struct HoroscopeComponent {
  @Prop horoscope : IHoroscope = {} as IHoroscope
  build() {
    Column() {
      Image($r(this.horoscope.src))
        .width(80)
        .height(80)
        .margin({top:20}) // Increased margin for better spacing
      Text(this.horoscope.sign)
        .fontColor(Color.White) // Changed to white for dark theme
        .fontWeight(FontWeight.Bolder)
        .fontSize(20) // Specified font size
        .margin({top:12, bottom:12})
      Scroll() {
        Text(this.horoscope.description)
          .fontColor('#E6E6E6') // Slightly off-white for better readability
          .fontSize(16)
          .margin({left:20, right:20, bottom: 20})
          .textAlign(TextAlign.Center)
      }
      .scrollBar(BarState.Off)
      .width('100%')
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Color.Black) // Dark background for AMOLED efficiency
    .justifyContent(FlexAlign.Start)
  }
}
