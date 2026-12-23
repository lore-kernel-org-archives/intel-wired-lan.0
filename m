Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590CD606A333
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 06:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=zyvylo1j;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ys3Xggv/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 324406063E;
	Wed, 23 Dec 2026 06:56:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X1yO9O7scjkq; Wed, 23 Dec 2026 06:56:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 57629606A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798008981;
	b=BOCVE8iST7B8S+j2UCwtTthpzyaW3jKT9MAwxCtSENhAzNlYE+/C0qO7FLc8P6lIkdhY
	 rTWAGLRZyqCVTuw7WAPIcIcAF9xyvikvy5+M+mgyogRSJKEEwQv7FRhSF09PtrzHrZcWg
	 E48mPU+vSESt4eVDV3QWu3UoN729fe4e55oMCpJxr58/RJjQa0bYKppXYE/8B0aPvu7j/
	 Btq2CmBjUPojTkyrQSTX5VHoBA1CWQ9FxrhG/72enMGI+mGW2rw0YHCgFDKqv6hoIp3Xx
	 cO4EJADQ8+go0Dj1T/5KRRSDQXPL8qUNUPc81cnow8/lKwThKOMIEtjBTsxRe7qmaug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798008981;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=TfM3zrQ4TWkoO4T1/KPPvagdGEPi95vgMv3uficSjrM=;
	b=lvo4a4yUPMkrUMJbM1bAinEVvH8TXjcQpGLb6pe9k0NF5m62mHVZt+h1ZzppMiqlP4rs
	 wPpaFRah2/xXTsTCWSsRFigIy1MV7+DvzQxasJ7M9TVC6Grf53RP9aO1nOZcS53fRqnzQ
	 uwO3g8GWzKNo/h5Z3FXAGApY75vrJB6IlyLQZgvW6ZM9Uf0CLLHSuXLYA2n7IRrbK+epg
	 wwCsEwM4hMLPumU2E3Y0J2hUiJc4SqdTBWWq38YEhgdyiac3bDCETC/+VQiHBY1WS7usb
	 FwytU1pYNLruiQJPMRxMLoTFo+FWac5fQj0rnQHjTAD4Ay8oIO4VKJGM8aPffOkUjcg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798008981;
	bh=TfM3zrQ4TWkoO4T1/KPPvagdGEPi95vgMv3uficSjrM=;
	h=Subject:From:To:Cc:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=zyvylo1jIHJ+NhXBClh4MYyxWLwC7EhDWqcF8eMly8lb6M1arABunOVaRVTikmHlM
	 hp1DlTYpeat8wIYO+AcxurtM3U1vtaxtN18nKPsintSGvSmTwIJdowrp1+rUS0k2EK
	 9AMEvCZwp+iBDkZLGv68yB1KdudY6N+kMrh9PhpHGnxK0rPBBhGO3Gb3ekQPGp/iga
	 jzxYb+ggDwR79RCNhQNXG9EcL3vKU2fmFA/iKuv8Jf3PoqD3zTC0oUHoRCN1osYh2V
	 XGdN+NByDbLWJ7NjTO+Kf9xvGMkoEykHXjkn0t7b4MNWURslxJ6JcydGNwXuV7XEUe
	 HlIKfu5T+Q7KA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 57629606A8;
	Wed, 23 Dec 2026 06:56:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DB379105
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 06:56:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CC48E402BE
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 06:56:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W21GlwsiOy07 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 06:56:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DEDB9400CE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::634; helo=mail-pl1-x634.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ys3Xggv/
Received: from mail-pl1-x634.google.com (mail-pl1-x634.google.com
 [IPv6:2607:f8b0:4864:20::634])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DEDB9400CE
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 06:56:18 +0000 (UTC)
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f77259413aso8250165ad.0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 22:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798008978; x=1798613778; darn=lists.osuosl.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TfM3zrQ4TWkoO4T1/KPPvagdGEPi95vgMv3uficSjrM=;
 b=ys3Xggv/SAC4ONfjzbDAxCKosXeblmXdGW7+Dt3OaMyGbp1YJbWlVnbPQH9zLR4Utm
 Fm6wt+nnqvrHpUnLVM7jtBPD0tuBG/Y8Ghrlrct5cbg5NwLimEu80iMMkqnaBFPlPaO4
 zO2gviMSD4TJTc0I9rHNNg6R9gjh1WcQlcavTT6QKapW2yGfEuIrrlxdrlFNy9L5fr7l
 tzFvPuSIK9mbyK2tWN8d/lOGOBADCUTw8FR1b7CSULU5Neeo+hVW/mFFckEFDz3MUjO0
 XeE2m4OdyFhv12NLoGtx+VVopmMARvFN7c7H+c5/ff6B04E6G6pItH/FwsmcviFUMY8k
 shSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798008978; x=1798613778;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TfM3zrQ4TWkoO4T1/KPPvagdGEPi95vgMv3uficSjrM=;
 b=G2mTwZwVJEAclEJX+9VZDA2N/xNFOj8Kpty+UA2lvNLwgH6Nm+CeVFRU4eFrXWp/pF
 SSM8npGfhZlhV9g3I2TUcIJiKmX/I5rID7uYOFqPEkV6Ogqjnc2We5L2ZwutUw3pQjZs
 mb5nAJL+3Kwxysfy6YiUM3pkWnlPlSdGfs6NZolIerM6ajS6P6u+krODsTujbYg/4Sz2
 z33BBgNw86crPBvw3HA9G8o0NuXWKospZWqAEz5NAaN6yqpZckdaLg9UooUC/2u04NHP
 QfSdy5ke/hB/QucPFbvwIA72rSPjPDiD57oucSm7upGz7Sm3UEYB4XQlkMO7YFBOMEOC
 pJ7g==
X-Forwarded-Encrypted: i=1;
 AL+hErHVpQvRDNgCCI64asJb62A4WUq3e4I5voTNYzUKuoWrU7Ipx3kdFapI0CkN7M7tg5GP+UJDPb1avG33yS6wKls=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHVulAZtL2vZEoL/RWnYaV9b5RDZj8sEwCzt+XWPIUJ9UVal0E4
 4Q+025EIydCo7ln5f77NSWlzjh1uDoVXjl4HK19TvEXH7CzoPBikxQWd
X-Gm-Gg: AZFdTZc9e3MPWk2yQ0G0uzvH+w2+7jJqO+bvKhWiN6Gbd/XAseH10Sjvmr1VVUCrphP
 QhXihS3DILVwRj3jTtst07OOhcds70mjbGThzaZQeQ43dg64jmv978z9c95cBqB1r1VwyLPZSfe
 eDnyHK/AFb9W+OQzyTEjf3LKsJ4T/EZe0zKoJhBeFd2MIbdpTC++peAvmK3yG7ac8bQFdyKa6eA
 GwKnop9ikYA5FRuRaQ63OzB4h+uIoq3uc1CVmf19OR2gxcliBBWykFLPZRgkppoB+W6+T98Xrz9
 Q8JSirx+oS/SPxvDkG1fQ+QCDvBaZNIU2wIiUfZYMhwGbBO/DD17g3diSJSLMmBwABTz1bt5+jf
 d19IxLOVMjLcoCGIkGd+50bsDmoYepW1noypxirRto/V6FNTmPN9up7oYLkCpll2MaKiVwV3KJd
 RV7jhwWwiGjqGcBPFSDdRkdPM5HIvOaPtCg+Y1LtWuIz5G977/ehVI6rZ0CZ7ry+wHquyX6VXcq
 C3N3kW++hMKUOZB+S71bOuXOYLvP/zX6QWufvN1LvFOsn6h8BX4vruIhIQ9UFuKZx5Ri0oFZrX2
 C+0mrJRfdBfay90n+aboqtl2/2KRwQj1vWhgSDnhMygV5jQcs+9oyTT9DCdWYEtHl1V8H28nmO3
 z8GKGai4=
X-Received: by 2002:a17:903:2312:b0:2f7:27a6:bbb7 with SMTP id
 d9443c01a7336-2f77210bd27mr41423635ad.5.1798008977679; 
 Tue, 22 Dec 2026 22:56:17 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f776db4c6bsm30416035ad.44.2026.12.22.22.56.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 22:56:17 -0800 (PST)
Subject: [PATCH net v3] ice: handle 200G PHY types in media type and PHY type
 dump
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 06:56:12 +0000
Message-ID: <179800897210.3075337.13439309658448023989@gmail.com>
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

ice_get_media_type() translates the PHY type reported by firmware into
pi->phy.media_type. Commit 24407a01e57c ("ice: Add 200G speed/phy type
use") added the 200G phy_type_high bits (ICE_PHY_TYPE_HIGH_200G_*), but
did not add them to the phy_type_high switch here, so every 200G PHY
type falls through to ICE_MEDIA_UNKNOWN.

On an E830 port with a 200G link, phy_type_low is 0 and phy_type_high
holds one of the 200G bits, so the media type becomes unknown. As a
result ice_get_link_ksettings() reports PORT_OTHER without a media link
mode, and ice_set_link_ksettings() returns -EOPNOTSUPP while the link is
up, so the speed and advertised modes cannot be changed.

Map the 200G PHY types the same way as their 100G counterparts: CR4 as
DA, KR4 as backplane, SR4/FR4/LR4/DR4 and AUI4 AOC/ACC as fiber, and
AUI4 as DA or backplane depending on whether a cage is present. This is
the same omission that commit 2a6d8f2de222 ("ice: fix 200G PHY types to
link speed mapping") fixed for the link speed translation.

The same commit also did not extend ice_link_mode_str_high[], which
still ends at bit 4. ice_dump_phy_type() walks all 64 bits of
phy_type_high and indexes that array with every set bit, so with
ICE_DBG_PHY enabled a 200G PHY type reads past the end of the array.
Add the names of the 200G PHY types (bits 5 to 12).

Fixes: 24407a01e57c ("ice: Add 200G speed/phy type use")
Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v3:
    - No code change. Resend targeting net instead of iwl-net, as requested
      by Tony Nguyen, and collect the Reviewed-by tags.
    - v2: https://lore.kernel.org/r/179670319189.1332326.8872307673988752534@gmail.com
    
    Changes in v2:
    - Also add the 200G PHY types to ice_link_mode_str_high[] (Tony Nguyen).
    - Drop Alice Michael from Cc; the address bounces.
    - v1: https://lore.kernel.org/r/179665804477.1184304.5098156870738807181@gmail.com
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code.
    It has not been reproduced at runtime. Compile-tested only (x86_64
    allmodconfig); not tested on E830 hardware.

 drivers/net/ethernet/intel/ice/ice_common.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_common.c b/drivers/net/ethernet/intel/ice/ice_common.c
index 90e01eb49ea2..f49197a3b7ba 100644
--- a/drivers/net/ethernet/intel/ice/ice_common.c
+++ b/drivers/net/ethernet/intel/ice/ice_common.c
@@ -84,6 +84,14 @@ static const char * const ice_link_mode_str_high[] = {
 	[2] = "100G_CAUI2",
 	[3] = "100G_AUI2_AOC_ACC",
 	[4] = "100G_AUI2",
+	[5] = "200GBASE_CR4_PAM4",
+	[6] = "200GBASE_SR4",
+	[7] = "200GBASE_FR4",
+	[8] = "200GBASE_LR4",
+	[9] = "200GBASE_DR4",
+	[10] = "200GBASE_KR4_PAM4",
+	[11] = "200G_AUI4_AOC_ACC",
+	[12] = "200G_AUI4",
 };
 
 /**
@@ -605,14 +613,23 @@ static enum ice_media_type ice_get_media_type(struct ice_port_info *pi)
 		switch (hw_link_info->phy_type_high) {
 		case ICE_PHY_TYPE_HIGH_100G_AUI2:
 		case ICE_PHY_TYPE_HIGH_100G_CAUI2:
+		case ICE_PHY_TYPE_HIGH_200G_AUI4:
 			if (ice_is_media_cage_present(pi))
 				return ICE_MEDIA_DA;
 			fallthrough;
 		case ICE_PHY_TYPE_HIGH_100GBASE_KR2_PAM4:
+		case ICE_PHY_TYPE_HIGH_200G_KR4_PAM4:
 			return ICE_MEDIA_BACKPLANE;
 		case ICE_PHY_TYPE_HIGH_100G_CAUI2_AOC_ACC:
 		case ICE_PHY_TYPE_HIGH_100G_AUI2_AOC_ACC:
+		case ICE_PHY_TYPE_HIGH_200G_SR4:
+		case ICE_PHY_TYPE_HIGH_200G_FR4:
+		case ICE_PHY_TYPE_HIGH_200G_LR4:
+		case ICE_PHY_TYPE_HIGH_200G_DR4:
+		case ICE_PHY_TYPE_HIGH_200G_AUI4_AOC_ACC:
 			return ICE_MEDIA_FIBER;
+		case ICE_PHY_TYPE_HIGH_200G_CR4_PAM4:
+			return ICE_MEDIA_DA;
 		}
 	}
 	return ICE_MEDIA_UNKNOWN;
-- 
2.43.0

