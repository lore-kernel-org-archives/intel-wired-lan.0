Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3D4606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 04:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VdoPEVve;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrmnRBbY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 398D380DBC;
	Tue,  8 Dec 2026 04:13:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CM9199qImcy7; Tue,  8 Dec 2026 04:13:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 42B5680A54
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796703201;
	b=KvlnthaExW4HxngIBDA2K1SjreMCRMytgydmJ38XzbSUqjhPSTqUPZSIaxMmsUw5tGGQ
	 XEVUo69AScWQ6oXjOtUi/XQfDKc40/pBbUKvvWGGbF/LVleZyiQ/UP+fmewDeslb6Y9m/
	 h6R+an0+4KBmhfwscGyftoUlpUIQC7+yvh0dPKSTAH6boy2x1rnOk7GLrjnOSLB71DljR
	 Lh+NcQPqn9HD7nwXioj+Bd8nOB9wGS0ayTN9yM3ncBpGU6s4VXxF8SAHyPMd87VOaN1Xz
	 iFSBbZ0ioKGC4bbSJNmFMOMhAZE2seil/LoADODqkut3eFVi9WkLezu1reVyDTg41xw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796703201;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Subject:From:To:Cc:Date:Message-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Da8Kr7tshqyIH5YRkLBtPoZZ5DCNduYf82ZY+pZT2no=;
	b=LNNTNAm16uWW6mBdGR7R3MeV8e0Hxp3DEcEdbE6VI/7uKjCaX5poB/2bGogJh5Mg1V8m
	 G/kUZHvXA+2VAhq3dMd+W4/nI+SlhxZPdCAo0iAyAlUVAbxkz+CwXhOEo9OpquadTtmOt
	 y7dJAJKs2RLPerPQjhP8tsUq8zXlSljjWaLquP31FG0eAZR/u5QKGmamGLWONKL2bpRNx
	 qYFevkWozQRi6gWk5q14t5d0s1YNbJpIKOuLxzrtQCg+2it/dAxP8T4AJeJFefmveZ3DX
	 vm4fbNDXqnK8SFpjpYRjLW4qK+qv2E+T8Wa67bawdqH0dR7dG7hkPmoB6nsJq1hZpnA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrmnRBbY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796703201;
	bh=Da8Kr7tshqyIH5YRkLBtPoZZ5DCNduYf82ZY+pZT2no=;
	h=Subject:From:To:Cc:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VdoPEVveeo0kq4uSsiOTHhJM+HMlAbyrTUeCdP+4uRHUHHNxRbdnjCTgYxyrbJQri
	 FkyIhaiugHDhbnKL5+ZS9HvQZuOHm95es1FMfUutHEHdp2JVDiAZHdB4hKmGVAym6/
	 Ni5sbNY8zLF/sSicKp3pDD4PxEX/MRemS+bk8y6SkZV80mnXuMQQ3NVSzMAmXsida7
	 2ZnYg8+61LUNr2Ewk2aTcM1SPD3NyvV8MUQzL32euES7h3t4gyF3g6k58p/5iSi0Fj
	 hdg6RaAnjBxFdN8xghAHAoj9y6QJX2TjjdeqnP7aKQjzh59Nf/5wtaMdd2Esa41ekS
	 tifejm7SjBRFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 42B5680A54;
	Tue,  8 Dec 2026 04:13:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C0502FF
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 04:13:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4D2C080A54
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 04:13:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EjhETgDCjj2w for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 04:13:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5863480986
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42c; helo=mail-pf1-x42c.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=qrmnRBbY
Received: from mail-pf1-x42c.google.com (mail-pf1-x42c.google.com
 [IPv6:2607:f8b0:4864:20::42c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5863480986
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 04:13:18 +0000 (UTC)
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8d9a1df134eso1732294b3a.2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 07 Dec 2026 20:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796703198; x=1797307998; darn=lists.osuosl.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Da8Kr7tshqyIH5YRkLBtPoZZ5DCNduYf82ZY+pZT2no=;
 b=qrmnRBbYQCcpN73L6/DXOdwr+9+r6P31GVM5CG6cmbU+J3vUMFPepG68dicpVuMnlg
 aGa+SLNsfFVjFoVFJ2DYTtgKC/SDDgZ2UdPVgLoICYX6Qclngx5y2X1TWEqKOoBxmex5
 Ecnz2+4eoW1QO/wA0aWq5+iXIoy4AdBcfcGKy8LlWWsSDE/nFDH/8lEGdEa0AoFFKJ0x
 8x5OhtWjilNbUOIaeUjqKc+W9qeC5xH0469nENYgH1PRHETxK0B2k1du+w1F+pLjCGaE
 FYZ/1ekmhGsduUsDDSXQhPrfXliLFfUM3HsxLBiyh3d23zl4Mj7MuuwIwMizn+VKo2wq
 x0MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796703198; x=1797307998;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Da8Kr7tshqyIH5YRkLBtPoZZ5DCNduYf82ZY+pZT2no=;
 b=hufEy2LROyOtA2KWK1CiAQ0PWFZGUvKD9gNgwcLp/leRK8PPlbhltluzBIxMUkw3fR
 ptZQMS2G+5PI94IjT0BePRcObeu0YJcXv0X9zS622jH2ss26iqRkKM94craImkqluPXN
 4GH4ZJlR6Clsr1GQu0WAx1e8pMMCk4O3P9ms5vqnD5ATMaRFAsh83EA4a9PnHG671SKC
 raRDIBKyjPHd8PMrpjCweejqiNtTkaOIJKgf/zhjVz4nwiz4fSSJ/Xe2ZDO5ghwmFOWA
 3214RWeI09llRGH11SLzCTE18X72lbLi9tci1QYKDFS8SgeHSjB3RKShnRQ0pgg6/OgZ
 qzSA==
X-Gm-Message-State: APuU4Z+DlwdgH6SSykeE6OBeys5LAZRZaly/Q0rFk4ADaP3ieLHT2g0f
 YVbreUhlXJSBA9W9MuMhJN1DAUyL1U+g0grQfcxvz79uU6dUpR135ZGz
X-Gm-Gg: AZFdTZdCGmF0LEAYNw8O7Ggx8eutaI+S1LlQM8K0NoiGu2Jz3hqe0IpUEXwPJz8WijQ
 h2ttHIbbULQ1vgAvbfLMI8tgbDndTe7fPa1YmNQSNpIccHzrYocbyQQkSi1nyz5uKwPkSg4zbSl
 8sP0RLKiz/fFYlhhRwQ/XOaL3Hrq9/lKQUVqVWb+VK9ZX8TD8Z/Tnh8ZAqk0DU29ZKciss+8V9m
 1Ru/MwV2RKP6Yc6xSdFvxzGyWi7O86pNcZNsfeIlBFjvbjr2SBQek6wDiccXM6QTpkNjAhhdUAl
 Ml2vaqvIWR8l1YCxXjqOGea2lN6lqJ8kbazMzcyTZHwbdkZkC/W9kWAXNEvu6KnYF3s9StK2RmE
 7d/RhzM11oiayYvnfgFICCVZA7XbihbPcXNyiQi7dH7w4MQcoD61VhboGSVqVaKpegdgOqI1k3y
 6kjbXg61jq+0Ttpb4uWd2DS6xr2fPCWZ4ZctB4FkMBshhCLOkBU2MqFJRPpQkQOFmmyF5NDZ/rg
 mvGreJY/Szd6ZjbbRPX1YkYLBCAVAd3We4Imewi6cFTDnATFrrXEyE3jjvH3O0oGEKSpq7gM3Qf
 GrgKLNKx3Q2f6BKB4MwWiIi8IyJ19fJjoS+ojy1E
X-Received: by 2002:a05:6a00:391d:b0:874:705d:f640 with SMTP id
 d2e1a72fcca58-8de2e0efe06mr10292719b3a.34.1796703198197; 
 Mon, 07 Dec 2026 20:13:18 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e0c77eab9esm3581806b3a.11.2026.12.07.20.13.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 20:13:17 -0800 (PST)
Subject: [PATCH iwl-net v2] ice: handle 200G PHY types in media type and PHY
 type dump
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 04:13:11 +0000
Message-ID: <179670319189.1332326.8872307673988752534@gmail.com>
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
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Also add the 200G PHY types to ice_link_mode_str_high[] (Tony Nguyen).
    - Drop Alice Michael from Cc; the address bounces.
    - v1: https://lore.kernel.org/r/179665804477.1184304.5098156870738807181@gmail.com
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on E830
    hardware.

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

