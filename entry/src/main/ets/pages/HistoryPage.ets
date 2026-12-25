
import { DBManager, BMIRecord } from '../utils/DBManager';

@Builder
function listHeader() {
  Text('History')
    .fontSize(24)
    .fontWeight(FontWeight.Bolder)
    .fontColor(Color.White)
}

@Component
export struct HistoryPage {
  @State records: BMIRecord[] = [];

  async aboutToAppear() {
    this.records = await DBManager.getInstance().queryAll();
  }

  build() {
    NavDestination() {
      Row() {
        Button('← Back')
          .fontSize(16)
          .fontColor(Color.White)
          .backgroundColor(Color.Black)
          .onClick(() => {
            this.getUIContext().getRouter().replaceUrl({
              url: 'pages/Index'
            });
          })
      }
      .width('100%')
      .padding({ left: 15, top: 10, bottom: 10 })

      Column() {

        if (this.records.length === 0) {
          Column() {
            Text('No records found')
              .fontSize('14fp')
              .fontColor($r('app.color.text_secondary'))
          }
          .width('100%')
          .flexGrow(1)
          .justifyContent(FlexAlign.Center)

        } else {

          List({ space: 8 }) {
            ListItem() {
              Row() {
                Text('History')
                  .fontSize(24)
                  .fontWeight(FontWeight.Bolder)
                  .fontColor(Color.White)
              }
              .width('90%')
              .padding({ top: 10, bottom: 10 })
            }

            ForEach(
              this.records,
              (item: BMIRecord) => {
                ListItem() {
                  Row() {
                    Column() {
                      Text(this.formatDate(item.date))
                        .fontSize('12fp')
                        .fontColor($r('app.color.text_secondary'))

                      Text(`${item.weight}kg / ${item.height}cm`)
                        .fontSize('14fp')
                        .fontColor($r('app.color.text_primary'))
                        .margin({ top: '2vp' })
                    }
                    .alignItems(HorizontalAlign.Start)

                    Blank()

                    Text(item.bmi.toFixed(1))
                      .fontSize('18fp')
                      .fontWeight(FontWeight.Bold)
                      .fontColor(this.getCategoryColor(item.bmi))
                  }
                  .width('90%')
                  .padding('10vp')
                  .backgroundColor('#1AFFFFFF')
                  .borderRadius('15vp')
                }
              },
              (item: BMIRecord) => item.id?.toString() ?? item.date.toString()
            )
          }
          .width('100%')
          .layoutWeight(1)
          .padding({ left: 10, right: 10 })
        }
      }
      .width('100%')
      .height('100%')
      .backgroundColor($r('app.color.background_color'))
    }
    .hideTitleBar(true)
  }

  private formatDate(timestamp: number): string {
    let date = new Date(timestamp);

    return `${date.getMonth() + 1}/${date.getDate()} ${date.getHours()}:${date.getMinutes()
      .toString()
      .padStart(2, '0')}`;
  }

  private getCategoryColor(bmi: number): string {
    if (bmi < 18.5) {
      return '#3CAAFF';
    }

    if (bmi < 25.0) {
      return '#44E643';
    }

    if (bmi < 30.0) {
      return '#FDE912';
    }

    if (bmi < 35.0) {
      return '#FF9416';
    }

    return '#F60207';
  }
}
