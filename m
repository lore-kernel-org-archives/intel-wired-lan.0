Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1495606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 01:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=jjIkMtqi;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=NJcfTJxS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7B1324057C;
	Wed,  9 Dec 2026 01:18:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0hFQ9zZS-m9B; Wed,  9 Dec 2026 01:18:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 65457405A1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796779134;
	b=HWDOEPxvWQTAcLwNd9/VttfjzuMYxcrJLugovcdPbEa0W7lJAYP1GRi/ibpNMUiDN9og
	 QanZxLXLBwSpjQOeNyEb34qPdXbbzdGjwINO/JWxaBFy247Xm5OK2131doXR4nBRES1bl
	 MiIaBAfWemZNn9WZcPlt8ga3JzKnhyo+vM5SujI+sCoV0d0NCHdhKMjPAhglka9YW6lo6
	 4eH8eqY3suexE/0qIet+S/nLKJxW2WeCU0plMoEYEyrD2SpS6bLL+JmaSV0457/JxaIxl
	 i0cieFuZ8yJbtmORK7viu+vuV8vxgZbqOOcn0ffy+6nOe8CxOI+tLaMkDYxbD3bwmeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796779134;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=eySsKj8pdCdavLftxXHqm1s5beT+hSdOcz2SdE1Fw+M=;
	b=kxS2wLy+34dfmrYDRUmT8WeUnhEJss8WF4dQ3ZzJI+X+NoPLX/sVHl3eThnHmGvufuPI
	 FqxP1MwM3m3GbNXBxiuAsZvhcd25Rx8cCuoFca7ZY933gBrvCj5x1H/rylhsZhdAGWG/d
	 kQ6l0HDEGt7In+DfrEYbQ3BgFCtM3kCUvg4h+/qYcXnIt/n1ped7rLORL+JQgfTaAjHY0
	 L43TNVw4lewEo4nVvYYF60/oZAMEjQ5fP236a/Ht/vdv6chJzJvY+a+MbgDOtiOuXFClt
	 Z4/Bi5FNuvpiuMhKgliFj29NLml/AAFr6WnMN6lxIgIzKmn9tDC77UzpZFz3Gn9CsEA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796779134;
	bh=eySsKj8pdCdavLftxXHqm1s5beT+hSdOcz2SdE1Fw+M=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=jjIkMtqiCcrtmGKZPmUwmNBbu58nt4Vg+xlYQ63QS6IS4Rl4j8qec8Mw2rWMXqyu3
	 CCjy/AfKnZgctUoAP9Ci+AdTbWLdv6CB3Gr3mAj9tvXFnLcP5kRifqMYrfIT5GCjb7
	 A4B2eqZpWBuOmrhhHtsKmkP5r9SD8wnUAlH9bkWjTpd/23vfmdXuo9eoNE5svCLAVe
	 c6STNXR8KETxcJ+UAS790BmHjAsQ73ivfpKWQX9fnHN3QbRT8yQYmskeJLAXhcTIxX
	 cBQs0ocimQQ6iiWwA9Bds3XXxddHXJbPLznkJALgWVLmjh/qb5HLDQ3Wj2zPMFfuZz
	 LR9X01XVyiOgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 65457405A1;
	Wed,  9 Dec 2026 01:18:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 85F72317
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 01:18:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 77CE260AD8
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 01:18:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7Bs46kvWz4Xl for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 01:18:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C9098606CF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com; envelope-from=an.wu@canonical.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=NJcfTJxS
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C9098606CF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 01:18:50 +0000 (UTC)
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id C78503FB65
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 01:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1796779128;
 bh=eySsKj8pdCdavLftxXHqm1s5beT+hSdOcz2SdE1Fw+M=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=NJcfTJxSpSe4QQSrjaB0h8fZdNS6QH3W5b88fWDcuta6H1nJPHAZtWE5gBe1usuCy
 5dJAf4vAgDyhfupussJnhAhH2A394w2Yl6G5EqfVkuPM73P4JXcIJ0vNfmRI6PWTvj
 T3dNJgb0KORpccFLTGjiTwvnlnIdo9Ihhjec9g39IP88++uAGhUcKvcTl4ZFmVk2lG
 GTpjBwH7vIsIAGZadx1F0sDMdmfPqHne8M7wW8l5Dp2CEtTNEqswuU1qASdtsCnB88
 bW0Uvmvcnc8vkvvtbFsWgVkbB4Uvvx44fma/Sg/pOGB48q9ENzNIcedTPtGzRFuFdY
 y1SFQYe+YdjC28SaVZgdklyJYBQQucszBzhipIg/8hLVF0FH75rmWeGver5CVyBYSA
 PPu+RWrhbi52QRzBhK4k/Y3XepVa5UYiiflViL01M3hZS09dpgf2r1NwoXQ+rIGhnf
 4oSStJV2V5KS78dgzJsHd6Sqp/kxwY/LNPihBzg4TjiJTky2EEvDdQjrEekdgdtmtN
 +vtcu663T8fd8EARQ3P27INdGeOO02TwHxGO3PTR3g/VjPe3f5Sb5nKtaepWLPqadc
 IEaZTbexXNzr4e0zZPg0FRmmM6zP9BOZLOKpkpq5rslBmxlkmpp+0ljiuODgbkFOVC
 ERC/KdFWl9pJqsqL3LAVZ7/M=
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8e148305674so86775b3a.0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 08 Dec 2026 17:18:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796779127; x=1797383927;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eySsKj8pdCdavLftxXHqm1s5beT+hSdOcz2SdE1Fw+M=;
 b=2YiystD1KmiIdeA8svd3KY3NshiVKYi97Y51pGYA7PBlICU3ecdAwBHrdVM4FvpIOh
 fGax/ScRJfCDO0y6cL5gYVmu1wzOG982LORchI8nCq+bEXdG9vVkLsJH4y6REp3Z9mPN
 C6Ap72Fhecaj6ORbfoMW1EjAZbZ2WwD6zEkx7fwRFsW1dswQNwUkEnUPZUYQOM97gOwJ
 zUuKMIlWcMN3pVCLZu8ot7cTYwP94r0mce24g/DCTRI6EIGQnXPrGHhb1zz2ciB6yfoC
 HqFRJfP0vp1oCG9lVlKTt0Lkb+6ar1Gu1C2eiPip8HAuxDuxlOmfWmh0cQanOmtgtLuE
 vkWA==
X-Forwarded-Encrypted: i=1;
 AL+hErEKen3iOYaibd4A9S4flnIWJg0/hCNwcf8CRtAidAoyeG4FrDc4ipcdg/KIVXQx1VWESemyV0Xj2vc3nHty23I=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHClZN4x8OzRoecmumrt2nX9hXJijXVKY6Q+bhvykl/MR9AvhPb
 ykMqx6Q9Mm1g6rCW+qqdD32ZZN3+zVNNuoeBAkMjgcPAwhxFznLjpd+gFu5WOvNvMHnTcRAY1z5
 SFWX0+UrAuHxX5TU0spWLL67N0LwAtXJb7GqOesn16PY0mKuGX83/2U6JAD5BC1IAg0WDa0nuT/
 SAEmc2HCsGkpY=
X-Gm-Gg: AZFdTZc52dOEy5dfh9UDNeA8KTM6Uarr5aZPh5jnstFFxLDrjknMU7vCfCN8BIdl2w6
 BZRwKTjz1kLPKYkY+q5awzpQB+MKmLiT2FH3Vpp4EFxMbWQxyml7QiGvtvs9UoX2dIevFn+rGoL
 mxtR+8+IuJmm6iGzBDQ+oMlUv8UsHUseMLrwJYjYbuDDqngvEC+lvRJFMVNNe4m7LV3SdcbcGLA
 RVh8Uo2ldzHmuO+dzJBQqwwaerNiTo/+r+GZXWCDkaVuMWAfCtY9Ssdg6DyJYB9gnBKOT6JxmJa
 ZVgiQlcA422I91bCpEQHApXknkpGA2FENvuKSNawqnc6wU6kvEUJYghfOf5Ul1KOlWMVDeTpbMR
 bRNnN5bngRupFrbYGJfUeAizdf8U6BsGOegxU+b6cvQigfVqlhK0SFItlaCegvqTXZb6j8FhbHU
 tn5fudME3s5kcxbesh5cjbf5QaN92NBxunrnT++gUy8zYWLuPh8UxpBnbkA7rsX/amDPc+v+aMa
 RA5YgTtceDE7BmclnTCgWdtsuPs2lSmO7xPe6cZWVBgXJs3OALr+g8b4CxBGuy2dRuOo5RzZMPh
 6JFb1AS3q5nsHRij
X-Received: by 2002:a17:903:26c5:b0:2ef:c13f:5e78 with SMTP id
 d9443c01a7336-2f42c7307d2mr17681275ad.4.1796779126844; 
 Tue, 08 Dec 2026 17:18:46 -0800 (PST)
X-Received: by 2002:a17:903:26c5:b0:2ef:c13f:5e78 with SMTP id
 d9443c01a7336-2f42c7307d2mr17681045ad.4.1796779126501; 
 Tue, 08 Dec 2026 17:18:46 -0800 (PST)
Received: from localhost.localdomain
 (2001-b011-2008-63d2-409e-34fe-2919-cea1.dynamic-ip6.hinet.net.
 [2001:b011:2008:63d2:409e:34fe:2919:cea1])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce17471ea7csm376043a12.18.2026.12.08.17.18.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 17:18:46 -0800 (PST)
From: ChunAn Wu <an.wu@canonical.com>
To: pmenzel@molgen.mpg.de, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH iwl-net v2] e1000e: add Dell Pro 14 systems to disable K1 list
Date: Wed,  9 Dec 2026 09:18:31 +0800
Message-Id: <20261209011831.445883-1-an.wu@canonical.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Dell Pro 5 14 P514270 (Nova Lake, I219-LM [8086:57b9], BIOS
0.1.23, kernel 7.3.0-9004-oem), the onboard Ethernet port does not get
an IPv4 address by DHCP when the cable is plugged in after the system
has booted. With the cable connected before boot, the port works. The
vendor reports this on every attempt.

K1 was re-enabled by default for Meteor Lake and newer by
commit 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake"),
which applies to this device. Disabling K1 at runtime with
"ethtool --set-priv-flags <if> disable-k1 on" makes the port get a DHCP
lease after hot-plug. A kernel with this patch, which disables K1 on
this system by default, was verified on a Dell Pro 5 14 P514270.

Default (K1 enabled), cable plugged in after boot:

  $ ethtool --show-priv-flags enp0s31f6
  Private flags for enp0s31f6:
  s0ix-enabled: on
  disable-k1  : off

  DHCP: no lease

With this patch (K1 disabled), cable plugged in after boot:

  $ ethtool --show-priv-flags enp0s31f6
  Private flags for enp0s31f6:
  s0ix-enabled: on
  disable-k1  : on

  DHCP: lease obtained

The dmesg messages "NIC Link is Up 1000 Mbps Half Duplex", followed by
"NIC Link is Down" and "NIC Link is Up 1000 Mbps Full Duplex", are also
seen at boot with K1 disabled, so they are not related to this failure.

The vendor's bug report lists the Dell Pro 7 14 2-in-1 P704270 and the
Dell Pro Precision 5 14S PW514270 as affected by the same problem, on
the same Nova Lake platform. Those two systems were not tested with
this patch.

Power consumption on a Dell Pro 5 14 P514270 with and without this
patch, as reported by the vendor's lab (1 minute average; the lab did
not state the unit):

                  K1 enabled   K1 disabled
  Short idle        5.5832       5.5269
  Long idle         1.2573       1.3306
  S3                1.2120       1.0093

Long idle is about 5.8% higher with K1 disabled, while short idle and
S3 are lower.

Add the three systems to disable_k1_list, in the same way as
commit 1d6500523b8d ("e1000e: add system to disable K1 list") did for
other affected systems.

Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
Cc: stable@vger.kernel.org
Signed-off-by: ChunAn Wu <an.wu@canonical.com>
---
v1 -> v2:
 - Describe the change, K1, and the BIOS version (Paul Menzel).
 - Add the power consumption data.
 - Explain which systems were tested and which were only reported.
 - Add Fixes: and Cc: stable tags.
 - Show K1 on/off results, and note that the half/full duplex link
   messages are unrelated.

v1: https://lore.kernel.org/netdev/20261202021543.119996-1-an.wu@canonical.com/

 drivers/net/ethernet/intel/e1000e/netdev.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c55c..7d50cbe5f249 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -67,6 +67,27 @@ static const struct dmi_system_id disable_k1_list[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 16 Plus PB16250"),
 		},
 	},
+	{
+		.ident = "Dell Pro 5 14 P514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 14 P514270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 7 14 2-in-1 P704270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 14 2-in-1 P704270"),
+		},
+	},
+	{
+		.ident = "Dell Pro Precision 5 14S PW514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 14S PW514270"),
+		},
+	},
 	{
 		.ident = "Lenovo ThinkPad P14s Gen 5",
 		.matches = {
-- 
2.34.1

