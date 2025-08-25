import ExpoExternalPurchaseCustomLinkModule from './ExpoExternalPurchaseCustomLinkModule';

export async function isEligible(): Promise<boolean> {
  return await ExpoExternalPurchaseCustomLinkModule.isEligible();
}

export async function showNotice(): Promise<string> {
  return await ExpoExternalPurchaseCustomLinkModule.showNotice();
}

export async function getTokens(): Promise<string> {
  return await ExpoExternalPurchaseCustomLinkModule.getTokens();
}