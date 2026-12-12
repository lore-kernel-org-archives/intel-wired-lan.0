Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D77606A33A
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 07:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dCEaSdBS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/qy1//B
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 05F0681279;
	Sat, 12 Dec 2026 07:34:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zwtbZG4kz_fh; Sat, 12 Dec 2026 07:34:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2948981E8C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797060853;
	b=h+ryW9GljA0VpNrwY0naQu3PQ7oE4wkqHlT4DMb2I7EDQyX4Pa8dBhpifoIrD50nKTJC
	 pdfQrOj8uaV381AWjzPbcoVtHwCSd8oVr6+7GwPM1HtcdVVvHywq21BQ0zLS+XeQiQRAJ
	 jFUsAKRqJOPV9pfmryhBQDSKidR0h159NGITiK27lOZ+Z8F/nD7vHwyWcp3/OMIrM4666
	 1ieHoG3w1VmqVNIAI6BiuYucC4XevKw5Pv24ddCeudftVJPWN70XJelDMjKccRHKS0fVe
	 GbH6A+g5uUwLyOkVlHkLhgXAQZ+afA5ebWDw0OjjdEMG/fXg6YW7GZsODHCYlM6QAiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797060853;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=zx/OMwhK3dElqoSIvCuVgH9q35A4iNSPd8oYEXrsMhA=;
	b=WIBV7f5l5Tjo/WVpeARqgpFhRIBN01j1RsOgS34hUPjffCKbnnYWrwl41ebpYhUXojVU
	 iH6cRPVc3VMfJmUjEd02x7klLQpWzbivwd0B8MR0mzrx78JiuCIGrx1lraluAuFmcTyJB
	 jhFBKtbjIR87Zb/BIG001QfUJUI2lptzIxl9drXj+Lqgn6A8ArirtjD4qTZy9omWeCvpk
	 m+UumOxEE/wtzq9PQQ4UxH6rllmb5jHms85MHS/en+xp7J5AqKCQWDqwooP7k23XPFNoV
	 oEFabPnw61OOC+07d478Crbv5K5GXKRhkdDTeFCFmpM1Y1DuOq37iTgWjkyROpuVFQQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R/qy1//B";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797060853;
	bh=zx/OMwhK3dElqoSIvCuVgH9q35A4iNSPd8oYEXrsMhA=;
	h=Subject:From:To:Cc:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dCEaSdBSJMRhexXR8EliGEcIeq2X8n5ojS3uo/GWsY3ESOgP3JjodetD3MqOBMU3N
	 n+EL10rSEjrqQG9ONtElo13z8Vw225Vw/l/rhQh38UnhZPdx+DVHMVhEmbN9ykV7QW
	 7Q1WFbPU11sjddOS/hcRQt/vVZpOYWBxjXCpCE2woGI4LGspSMYW9c02isVhZPgxHJ
	 PtW2eLso8UCXaPZf74QGSSMtdemmzgE/lZWfXQT1FnGMc4757hnCMdT36Liv3bVSAw
	 zdvdNVzApT1+hMser78Gi4MyqK6M/DZyqAV5u8TKdVEsyKqqfQIM5UiSBTkdCGym+B
	 yL32MFEADalCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2948981E8C;
	Sat, 12 Dec 2026 07:34:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D6EC8750
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 07:34:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BD71B81E8C
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 07:34:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yr0T_bgbWUau for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 07:34:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D368B81279
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1033"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1033; helo=mail-pj1-x1033.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=R/qy1//B
Received: from mail-pj1-x1033.google.com (mail-pj1-x1033.google.com
 [IPv6:2607:f8b0:4864:20::1033])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D368B81279
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 07:34:10 +0000 (UTC)
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b5489c6b26so825900a91.2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 23:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797060850; x=1797665650; darn=lists.osuosl.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zx/OMwhK3dElqoSIvCuVgH9q35A4iNSPd8oYEXrsMhA=;
 b=R/qy1//B2+KAbYwf4fDkGo/OTXKxs7paMqHdY+NqXArgHCpCwlcB7Y/2qZj/AxDm/T
 k33407vPf+U+y+fJXdbuymR0aSQVxBtHvGVxzglAk0a+S5ZtRva7enjk4HNvdAiv9SsP
 SLuNahETUn2Y5/aLukwPaAdlW5LERhxPelsjSw1SnyoiDnWGF51qyVdzyX42mee4Qi6m
 UUiw2gKqzk+MP1odIio4JYQz4xgtQFkhdT5HHwg9xhZ+3V2SgdQ/HFeLgB6Rl8M+ZIPM
 Eiw/kon4V0PeEjLzGUn51zsGQrfC25WONLkmpa33Ogo/WsGFDnaClMdByyrsYBuh8kxr
 TmZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797060850; x=1797665650;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zx/OMwhK3dElqoSIvCuVgH9q35A4iNSPd8oYEXrsMhA=;
 b=hwEIBZCa4gtOv1QrMFGEmhktUIb0zh8gmH8YuGeRvtflCdqowLHTI1GGNb3pdNGV2E
 4ZImWutmOzGkIGC0Ab5vnkYjehwDDIttpoPne3CZAByLOH/r0a7YW0g1MqumbZ6gptfn
 3oqY+zWYNfYnJUnvLFeuUthCDggwza+s4iJXek9Ll7bho3qNbXiWALb6tetFobqAQhru
 2Iy+SCDPR579yyKvCNMub5glS33NbU6o9guUYDM2ws9Xk18u6XJCWTFXROMT4FW9VmfZ
 zP/GoPvAzp1wEvKUNMCj6gtE8eH7XZA2R4l5ltv/FqC8KhKtydIsaFBEJwLZJr0feaij
 6uEA==
X-Forwarded-Encrypted: i=1;
 AL+hErGCeYacvfFwEyOMsMXJ6w8uhgkJI5XEL/w03R/dE8JY6qyTn52ExNvtkXaqOcMWYilc/xbuDmYKqOKC2HC2zHs=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFl2XpLxN7irAXDeSrTfyRNW+wK1gKAiyMezb1PfrclzY51LElA
 IIAb8i2uFIYL45u23zZPjuvDCafhGmAB5+ZCi+1hqOUUIkgC2Wva4Mev
X-Gm-Gg: AZFdTZesubsuC1EM63o747K4zoXJibOoeF631a7Ub6spTk+GjI4cGz1OZQ14lBhhLqC
 zo7eJmszFgnLQg8L/kg7/TYlHbytBqV3M5biIFWnnjFIqSImHDA49HEVfDOIqGLtifbrGNZvEaz
 4mCVmJGuHyGKMFj884gZYOFR1C9+u6oGUBVH18Qn67flImXHjTgi0rClmYeB5FXHrBY3LMFobd5
 e4S0ehFaYu5QjcSWelxy74fml1bnF8I70E90RXVJdR4GGuokQhISIgUZUg1QspdCwVixAb9e187
 ld0oKTMwN9q6FCLDaBA2DFbXNpwuFdBAp9AVNLvCLd3gdyVSjkQBk0gcJAPoxSxZJfW+j7S5mp4
 LKMUHS588h6hRiXSNSrRgbTzk3xp4pwoiQmrGrJXu+k8cymPdDXbBKcoF6SHCo7nh1o2CF3TRSl
 nFKwVi5kuUd2JTzxN/aXl5ScPajY6JHpaYrypm78/cNwE6f/OlovYPKnptLGZxyD/Vv9fNaDDe6
 bsxghvZWdS0V/mBMjTrVnBYAb+yyulNEzBLkz8dGuuIHgn/tjX+Gm0Mmed0K2ec844SK9C2tegD
 qRlPpRaYCPjZL9o3sY+4CtbB7THq1InFuNFocQb7NCsGtGM7S6U4P7b1N44Ahg==
X-Received: by 2002:a17:90b:48c7:b0:3b3:b0f4:1bed with SMTP id
 98e67ed59e1d1-3b8e9fc08bcmr93421a91.19.1797060849866; 
 Fri, 11 Dec 2026 23:34:09 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf08f1f9sm7294708a91.14.2026.12.11.23.34.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 23:34:09 -0800 (PST)
Subject: [PATCH iwl-net v3] i40e: report 1000BASE_T_OPTICAL PHYs as 1000baseT
 copper ports
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Jesse Brandeburg <jbrandeb@kernel.org>, intel-wired-lan@lists.osuosl.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 07:34:03 +0000
Message-ID: <179706084372.2541082.1987419293392896213@gmail.com>
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

I40E_PHY_TYPE_1000BASE_T_OPTICAL (a 1000BASE-T copper SFP module) is
handled inconsistently:

- i40e_get_settings_link_up() reports it as 1000baseT_Full, but the
  result is then intersected with i40e_phy_type_to_ethtool(), which
  lists I40E_CAP_PHY_TYPE_1000BASE_T_OPTICAL under 1000baseX_Full with
  the SX/LX fibre types. The intersection drops 1000baseT_Full, so with
  link up the port reports no 1G link mode at all and
  i40e_set_link_ksettings() rejects 1G advertising or forced speed.

- i40e_get_media_type() has no case for this PHY type and returns
  I40E_MEDIA_TYPE_UNKNOWN, so the port is reported as PORT_OTHER without
  the TP mode, and i40e_set_link_ksettings() refuses changes with
  -EOPNOTSUPP while the link is up.

Report the PHY type as 1000baseT_Full in i40e_phy_type_to_ethtool(), as
i40e_get_settings_link_up() already does, and map it to
I40E_MEDIA_TYPE_BASET like I40E_PHY_TYPE_1000BASE_T.

Fixes: 48becae60f7e ("i40e: Recognize 1000Base_T_Optical phy type when link is up")
Fixes: 1eaae5198e0d ("i40e: convert i40e_phy_type_to_ethtool to new API")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v3:
    - Also map I40E_CAP_PHY_TYPE_1000BASE_T_OPTICAL to 1000baseT_Full in
      i40e_phy_type_to_ethtool(). Otherwise the link-up 1000baseT_Full is
      dropped by the intersection with the capability masks (Tony Nguyen,
      Sashiko review). Add a second Fixes tag for the commit that moved it
      to 1000baseX_Full.
    - Reword the subject and commit message for the wider change.
    - On autoneg (Sashiko review): with media type BASET this PHY type can
      disable autoneg, as I40E_PHY_TYPE_1000BASE_T already can. That is
      intended, since both are 1000BASE-T copper.
    - v2: https://lore.kernel.org/r/179696485370.2234001.6506571797373415653@gmail.com
    - v1: https://lore.kernel.org/r/179682504540.1751088.2207882516178221625@gmail.com

 drivers/net/ethernet/intel/i40e/i40e_common.c  | 1 +
 drivers/net/ethernet/intel/i40e/i40e_ethtool.c | 6 +++---
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_common.c b/drivers/net/ethernet/intel/i40e/i40e_common.c
index 026b35e5a000..4182f1ece870 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_common.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_common.c
@@ -592,6 +592,7 @@ static enum i40e_media_type i40e_get_media_type(struct i40e_hw *hw)
 		break;
 	case I40E_PHY_TYPE_100BASE_TX:
 	case I40E_PHY_TYPE_1000BASE_T:
+	case I40E_PHY_TYPE_1000BASE_T_OPTICAL:
 	case I40E_PHY_TYPE_2_5GBASE_T_LINK_STATUS:
 	case I40E_PHY_TYPE_5GBASE_T_LINK_STATUS:
 	case I40E_PHY_TYPE_10GBASE_T:
diff --git a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
index 6a992df06fa1..eb6efb99ebae 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
@@ -564,7 +564,8 @@ static void i40e_phy_type_to_ethtool(struct i40e_pf *pf,
 			ethtool_link_ksettings_add_link_mode(ks, advertising,
 							     100baseT_Full);
 	}
-	if (phy_types & I40E_CAP_PHY_TYPE_1000BASE_T) {
+	if (phy_types & I40E_CAP_PHY_TYPE_1000BASE_T ||
+	    phy_types & I40E_CAP_PHY_TYPE_1000BASE_T_OPTICAL) {
 		ethtool_link_ksettings_add_link_mode(ks, supported,
 						     1000baseT_Full);
 		if (hw_link_info->requested_speeds & I40E_LINK_SPEED_1GB)
@@ -692,8 +693,7 @@ static void i40e_phy_type_to_ethtool(struct i40e_pf *pf,
 							     10000baseLR_Full);
 	}
 	if (phy_types & I40E_CAP_PHY_TYPE_1000BASE_SX ||
-	    phy_types & I40E_CAP_PHY_TYPE_1000BASE_LX ||
-	    phy_types & I40E_CAP_PHY_TYPE_1000BASE_T_OPTICAL) {
+	    phy_types & I40E_CAP_PHY_TYPE_1000BASE_LX) {
 		ethtool_link_ksettings_add_link_mode(ks, supported,
 						     1000baseX_Full);
 		if (hw_link_info->requested_speeds & I40E_LINK_SPEED_1GB)
-- 
2.43.0

