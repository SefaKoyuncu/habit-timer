@Entry
@Component
struct WidgetCard {
  /*
   * The title of the habit.
   */
  readonly TITLE: string = 'Habit Status';

  /*
   * The info of the habit.
   */
  @LocalStorageProp('habitName') habitName: string = 'No Active Habit';
  @LocalStorageProp('todayDuration') todayDuration: string = '0s';

  /*
   * The size of the component.
   */
  readonly FULL_WIDTH_PERCENT: string = '100%';
  readonly FULL_HEIGHT_PERCENT: string = '100%';

  build() {
    Stack() {
      Column() {
        Text(this.TITLE)
          .fontSize(12)
          .fontColor('#B0B0B0')

        Text(this.habitName)
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
          .margin({ top: 4 })

        Text(this.todayDuration)
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor('#00D4AA')
          .margin({ top: 8 })
      }
      .width(this.FULL_WIDTH_PERCENT)
      .height(this.FULL_HEIGHT_PERCENT)
      .justifyContent(FlexAlign.Center)
      .backgroundColor(Color.Black)
    }
    .width(this.FULL_WIDTH_PERCENT)
    .height(this.FULL_HEIGHT_PERCENT)
    .onClick(() => {
      postCardAction(this, {
        action: 'router',
        abilityName: 'EntryAbility',
        params: {
          message: 'from widget'
        }
      });
    })
  }
}
