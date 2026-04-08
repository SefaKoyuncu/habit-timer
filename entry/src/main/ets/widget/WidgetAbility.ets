import { FormExtensionAbility, formBindingData, formProvider } from '@kit.FormKit';
import { Want } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { preferences } from '@kit.ArkData';

const TAG: string = 'WidgetAbility';
const PREFS_NAME = 'widget_prefs';
const FORM_IDS_KEY = 'form_ids';

export default class WidgetAbility extends FormExtensionAbility {
  async onAddForm(want: Want) {
    hilog.info(0x0000, TAG, 'onAddForm');
    const formId = want.parameters!['ohos.extra.param.key.form_id'] as string;
    await this.saveFormId(formId);

    let formData: Record<string, string> = {
      'habitName': 'No Active Habit',
      'todayDuration': '0s'
    };
    return formBindingData.createFormBindingData(formData);
  }

  async onRemoveForm(formId: string) {
    hilog.info(0x0000, TAG, 'onRemoveForm');
    await this.removeFormId(formId);
  }

  private async saveFormId(formId: string) {
    try {
      const prefs = await preferences.getPreferences(this.context, PREFS_NAME);
      let formIds = await prefs.get(FORM_IDS_KEY, []) as string[];
      if (!formIds.includes(formId)) {
        formIds.push(formId);
        await prefs.put(FORM_IDS_KEY, formIds);
        await prefs.flush();
      }
    } catch (err) {
      hilog.error(0x0000, TAG, `Failed to save formId: ${err}`);
    }
  }

  private async removeFormId(formId: string) {
    try {
      const prefs = await preferences.getPreferences(this.context, PREFS_NAME);
      let formIds = await prefs.get(FORM_IDS_KEY, []) as string[];
      const index = formIds.indexOf(formId);
      if (index !== -1) {
        formIds.splice(index, 1);
        await prefs.put(FORM_IDS_KEY, formIds);
        await prefs.flush();
      }
    } catch (err) {
      hilog.error(0x0000, TAG, `Failed to remove formId: ${err}`);
    }
  }

  onUpdateForm(formId: string) {
    hilog.info(0x0000, TAG, 'onUpdateForm');
  }

  onChangeFormVisibility(newStatus: Record<string, number>) {
    hilog.info(0x0000, TAG, 'onChangeFormVisibility');
  }

  onFormEvent(formId: string, message: string) {
    hilog.info(0x0000, TAG, 'onFormEvent');
  }

}
