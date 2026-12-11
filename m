Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E801606A31D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 04:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=2vC/9Bpw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saEuct0F
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 14DE380F1B;
	Fri, 11 Dec 2026 04:53:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NHWluKWZKdDc; Fri, 11 Dec 2026 04:53:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3977380F1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796964828;
	b=b/GdXAossx0m83y2gGShPsp78FucLk5gzFvp2cuEDme7LrVN1MpX9BEIgXvUuaseQIEh
	 jrX+eM7uK6PBCKrpit4cCO+Rkf7Qwr5WrIGgcJnHckBqeflYlReQ3CYxnuM5QL/H7NyDY
	 iRN1TWFWW8sK5heDjpJB8HyosgZOmvYp/knQSLgjV1YyZaA33Zq3z0V6RXjmaOAcZIp3Z
	 eFGGQ4DjsC4l88Khslp/4aolWRLplqQRa3+eUh0KOuYivD4GFudZtSGj38BkHGU/VuAj4
	 1Zpy1+4sQysWn7XVbQQMfI47odaHLagvcOYMBSbSXRylbQjHs6OsmCtAXsWLvvbhygg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796964828;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Subject:From:To:Cc:Date:Message-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=pSGVGy0YhEcntr82i6cteR+TgYEQ9jVIuqkZ9avqUao=;
	b=fW4kPo6IWnR8TeGcBFBg22Q1CpDy/Yj2Qp1FMAfr8zRs3+zuvzz3rMgfG5OzoYr8hXd/
	 Y6Sn3+dAdINbWtLSXH6YH4/I0s0PquGSEJ0Hi/w7/fUQ+D2bCbg94oRfZbm0RHWIAkAuz
	 GGDhqQm5rOiclWbdZIQcLq/FUzukPqxH1OalZ655aOsQRZUcyM1IYD55/wY1jAKVXUVci
	 8ZpyqAjzptTruZXh36MC7FPXOvoLB3mbNqVD7v9fPNvRLScyBYU1ObIfV4B4pHUE2m6yc
	 C3EXS/P760rV/9A12lNfy8SPZJ1edVByzUy65zr9+9HNkYGs1eQ2kpupQetPc4ET27A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saEuct0F;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796964828;
	bh=pSGVGy0YhEcntr82i6cteR+TgYEQ9jVIuqkZ9avqUao=;
	h=Subject:From:To:Cc:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=2vC/9BpwXwhzdxPnDVgJjHA5UK2H6BtjCnSroPjCCLzLz8NMdqwi/PWotBYzXJSBH
	 oP1fmZsoVy0raY4cGWswEnKFFkp/My4ao+7Qe+lXZJHpGlzsubB1olkfyN+iGbmc5d
	 t6Usz+JziYRBkaxJ4LtrA2NHjBkxibPAGq1Zxisorim81LLbxdbKCQVIiFxghPm7dY
	 P6gVO4b+ycDcQKERZrPH+3CRoDHGFkHBMlDYm/wEmfK/qIAZ7Jc98d/Odjj8nNydXU
	 opyR398DJalxjwe5t5dJJ9u/u6QQ3IUJ9u0S6ECAR2XcaC8bTw7xi3YjiRFL/AdauP
	 FQlPd+g+xuZAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3977380F1C;
	Fri, 11 Dec 2026 04:53:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B4998426
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:53:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9AFFA80F1C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:53:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vBOX87XZ8R2R for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 04:53:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BC2EC80F1B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::430; helo=mail-pf1-x430.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=saEuct0F
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com
 [IPv6:2607:f8b0:4864:20::430])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BC2EC80F1B
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:53:45 +0000 (UTC)
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8e8253e8cc1so158266b3a.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 20:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796964825; x=1797569625; darn=lists.osuosl.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pSGVGy0YhEcntr82i6cteR+TgYEQ9jVIuqkZ9avqUao=;
 b=saEuct0FlcyPGacqUH0pnlpTo4dGpA49KT2UNU4sdkG/x+6IwWU4zXV9vHAvgfhmSQ
 fSEwLwqrcd8b9PQiYEZ16EVRjU/m7D1p1dqnlt/Js4k7pIjQ94w2H4bbjJ1sd9fVZy3x
 VIgPbYZkzBl0716XA/QmqzlnJjOTWJZfU9qGxFU54ydP1sjAuHAOqiAM7KRl92wK0Kfz
 RDh+IUOiuM5jNuXq3fqHPqyGsvCjKZi7c2TMPx2OxKNh5WsUFlRtLKwtyecsvjO17UaM
 lSigLjL55p5W4us7sKlamYWsNHt9ckFVNkDpMAaO6Z8Okm9KHajuOHeuYsELZ4nR6+tp
 CZcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796964825; x=1797569625;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pSGVGy0YhEcntr82i6cteR+TgYEQ9jVIuqkZ9avqUao=;
 b=s1a+dRTC8zNGo00vbrinIfeqqDobYJp/0fTs5XqBR/qgr3xxYyB4nYDYmhkQkzPJ+I
 kt9XC+YzxXidqpeLRjPSinmDuchbK96/qvPOI92BeluOZC9odPTES2DbxXYuciNFLAVw
 pTuyFmBCUeuzMGeTMSTrRAAs7wISHLTa2g3QyZV0gs5gfnhfFLx7iVu1Kar5+Dylcl2W
 tuKmSf6YWjmyvx1/gbxIgaQWvYnmIjJBbwuDoaqr3SAK9dvANoeZH9QXkUND/Pa90ynY
 nzOUmnw4x87fE7LKUXf5Z1s54yaLG2B45DbB3QeVXFrGlQjIHfsf5Vm4iH4mJc3RCRwm
 xLCw==
X-Gm-Message-State: AB4q+uElAKyt9BdDLSEZEoyQb438jIkdHiktvYx6R9UhuQJBDUjOTSp5
 W31td4eLF1SkPhQTZe+oPIijMR40vaKL3I3ocPNtnNXXTJzXCXvr+Ei0
X-Gm-Gg: AZFdTZel7kRWspdn7Vwk+/beZgccQZiNmsSyQLOaTjAspsv0iV/iXB73uNlBvoxlqrm
 JkhYTFbrmJC2OOg32+XdYwHG9J8q3lXwxu7UHZktftzwvy+yUh42FAAkAAdLW7cBAroMExDTVNn
 pspAIYbKE1KwdZi+AbhFUnzUGnPgv8RKCW/tkKbFBkuhgLeHwvj440kkyAnuGPCzuBwP3xJT8DJ
 2WjTqERVM6VAysL1TAln25TttpBWHXsUmyj4onsYZLKDzQwPrEP7mqec+9+7DFxRQqTEwjNeJf4
 mjOqjqUjRAWr+IA1BYDhRjL0THkOSMdgX4LkFcdGxpwmaMRbIUm1eKM3W1HbbPkUJg2+UellP1d
 /hvSkD2oJxpJOO2W8k1HCSryYNXxiZ44buXikQF+k7xMk2xrSEYyxeSQdcb4zwTyXS0KojWDRxD
 bgTTtZjZ60JZWxkh19MsITZ8PMvPp278eIWu9mAXQjf57LUjHltoG7QyZPoNGrjfQunmi74rzSu
 0rTjIfgLORaqv2xyxDEhnZ94eVWW5hLqEREX4OaYfCZrywOnmjcQKgjmdNeCSbIMEC4TwpILoPs
 zyQGEbPPyd7ZVCtEt0uyBGQudzcm+stqgeE/QQny
X-Received: by 2002:a05:6a00:2996:b0:8b5:c1f1:e94b with SMTP id
 d2e1a72fcca58-8e7c5c3319amr1599812b3a.49.1796964824617; 
 Thu, 10 Dec 2026 20:53:44 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm682980b3a.47.2026.12.10.20.53.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 20:53:43 -0800 (PST)
Subject: [PATCH iwl-net v2] ixgbe: report active DA cables as direct attach in
 ethtool
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 04:53:37 +0000
Message-ID: <179696481769.2233426.18330920650145429874@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

ixgbe_get_link_ksettings() first switches on hw->phy.type and, for SFP+
and QSFP+ PHY types, then on hw->phy.sfp_type to pick the ethtool port
type. Active limiting direct attach cables are missed at both levels:

- ixgbe_identify_sfp_module_generic() sets hw->phy.type to
  ixgbe_phy_sfp_ftl_active (Finisar) or ixgbe_phy_sfp_active_unknown
  (other vendors) for active SFP+ DA cables. Neither is in the outer
  switch, so these cables hit its default branch.
- ixgbe_identify_sfp_module_generic() and
  ixgbe_identify_qsfp_module_generic() set hw->phy.sfp_type to
  ixgbe_sfp_type_da_act_lmt_core0/1 for these cables. Neither is in the
  inner switch, so QSFP+ and Intel/Avago branded active DA cables hit
  its default branch.

Both default branches report PORT_OTHER, so "ethtool <dev>" shows
"Port: Other" instead of "Port: Direct Attach Copper" for active DA
cables. The link itself works.

Add the two active SFP+ PHY types to the outer switch next to their
passive counterparts, and the two active DA sfp types next to the
passive ones in the inner switch, as the 10G-BX types were added to the
same switch in commit 483dd5f36f89 ("ixgbe: Add 10G-BX support").

Fixes: ea0a04dfc1c6 ("ixgbe: add support for active DA cables")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Also add ixgbe_phy_sfp_ftl_active and ixgbe_phy_sfp_active_unknown to
      the outer phy.type switch; without them active SFP+ DA cables from
      Finisar and unknown vendors never reach the sfp_type cases added in v1
      (Sashiko review).
    - Drop Don Skidmore from Cc; the address bounces.
    - v1: https://lore.kernel.org/r/179682523132.1752600.56310336593378823@gmail.com
    
    Similar fixes:
    - 483dd5f36f89 ("ixgbe: Add 10G-BX support"): added the new 10g_bx sfp
      types to this same switch.
    - 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"): same
      shape, new enum members missing from a translation switch.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index c98c440ccb20..64766328d72b 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -323,7 +323,9 @@ static int ixgbe_get_link_ksettings(struct net_device *netdev,
 	case ixgbe_phy_nl:
 	case ixgbe_phy_sfp_passive_tyco:
 	case ixgbe_phy_sfp_passive_unknown:
+	case ixgbe_phy_sfp_active_unknown:
 	case ixgbe_phy_sfp_ftl:
+	case ixgbe_phy_sfp_ftl_active:
 	case ixgbe_phy_sfp_avago:
 	case ixgbe_phy_sfp_intel:
 	case ixgbe_phy_sfp_unknown:
@@ -336,6 +338,8 @@ static int ixgbe_get_link_ksettings(struct net_device *netdev,
 		case ixgbe_sfp_type_da_cu:
 		case ixgbe_sfp_type_da_cu_core0:
 		case ixgbe_sfp_type_da_cu_core1:
+		case ixgbe_sfp_type_da_act_lmt_core0:
+		case ixgbe_sfp_type_da_act_lmt_core1:
 			ethtool_link_ksettings_add_link_mode(cmd, supported,
 							     FIBRE);
 			ethtool_link_ksettings_add_link_mode(cmd, advertising,
-- 
2.43.0

