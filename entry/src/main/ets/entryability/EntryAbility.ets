import UIAbility from '@ohos.app.ability.UIAbility';
import Want from '@ohos.app.ability.Want';
import AbilityConstant from '@ohos.app.ability.AbilityConstant';
import window from '@ohos.window';
import { StorageManager } from '../utils/StorageManager';
import { VocabularyDatabase } from '../data/VocabularyDatabase';

/**
 * 应用入口能力
 */
export default class EntryAbility extends UIAbility {
  async onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): Promise<void> {
    console.info('WordMaster Ability onCreate');

    // 初始化存储管理器
    const storageManager = StorageManager.getInstance();
    await storageManager.initialize(this.context);

    // 初始化词汇数据库
    VocabularyDatabase.getInstance();
  }

  onDestroy(): void {
    console.info('WordMaster Ability onDestroy');
  }

  async onWindowStageCreate(windowStage: window.WindowStage): Promise<void> {
    console.info('WordMaster Ability onWindowStageCreate');

    // 设置主窗口
    windowStage.loadContent('pages/IndexPage');
    console.info('WordMaster: loadContent called');
  }

  onWindowStageDestroy(): void {
    console.info('WordMaster Ability onWindowStageDestroy');
  }

  onForeground(): void {
    console.info('WordMaster Ability onForeground');
  }

  onBackground(): void {
    console.info('WordMaster Ability onBackground');
  }

  onContinue(wantParam: Record<string, ESObject>): AbilityConstant.OnContinueResult {
    console.info('WordMaster Ability onContinue');
    return AbilityConstant.OnContinueResult.AGREE;
  }
}
