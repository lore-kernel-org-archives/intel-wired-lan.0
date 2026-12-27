Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05A8606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sun, 27 Dec 2026 08:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=cST2WEE8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLpyh+gl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AEEF780A55;
	Sun, 27 Dec 2026 08:11:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y1eCdtd-_yUW; Sun, 27 Dec 2026 08:11:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E389780AEA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798359064;
	b=LIHrUpRqI5GmctpyVthy6dzxsMCg7U0z208iu5Jxri07/LXwk0nnrc8FTr417+krUoaS
	 C6kTxZdg37p3G8iVPFAAWO3oQ8jK3EH4CYcUUgJQ4/ypYE24+LQtgewxnhrdQKV/QxgNT
	 NWhNci/9splHShAu4X6ikesHMRpityTGDveQUCB57Irzv+nyq1zIvZ0TIA4eWm64HJa//
	 iFEJi+UWlp1cxaLKU9DJVu6IyjrO0dsecCuMEO2P3VL3gTBiKIskvv6p/J8LgxH7Jt4nw
	 Mn/J4D6A4JGpHo6irG3ZK30SRysTFsOMw4f+stIcdlFar2nXmZc3moQgBIV7EaDnyZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798359064;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Subject:From:To:Cc:Date:Message-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
	b=JCbG1+wiJ2jV98XkcFGL+/xPb6RDLuDcNdjG9jMLSqEsUk7XNRUI4/jrWXLURdMW56qw
	 QcuM0cJAMFktx2IamekTx2J0pOxerzMwFhlBGQP6JUJG1PxN7oVxJ3gXE7gR/zh64eS0p
	 ocyzrv0J0pt4nt279OtTHZgez+0mFDU337ZfRXGAbTGWTgzfEajm/zuThyQPy6JQSSQ4g
	 yM0VhcczauIw+Xt4Jl3nQIaZ6XYrAlFvA3IXB1XbJ/TKsO6RcwzFsc1Sot/zDsYSQMN2W
	 xMIpiKnoYRPPEJ8kcGJJOgCfL90TtPrIuTZcPPBfXyIqwFiopvkYkEXjJ6qQYkUPW7Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798359063;
	bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
	h=Subject:From:To:Cc:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cST2WEE8sc+XwOlYmgwUCuggd69dn2WTxJJIBBJn1Uy3dx4HkExtSTwoQyi203b0l
	 X2mJXYyL35JJw0B+3l82N3NPZZk3+7UpbONtbyqiCKHVcVVOOXpinNZarIXNMTPQv9
	 /queoGGLTUHp3/vcZisBZd0gCFdMFaIlOMzMH0ncUCTvF737R2W/gklQfc3pjrhaNJ
	 sWvb/BcA12YpHQBmpPTVFf5BAtctF5z9/k2B0iDd6kXg/OMayzoM23oivC1Scog5yn
	 KpK9FbriWYLcjyrc6+SwRXjvQsNSgGPA9JdGs+UTMTzHEjL1j7Z4B+D/MkiTxXOJ62
	 7xXHfN1XEeqPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E389780AEA;
	Sun, 27 Dec 2026 08:11:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 94F252A8
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 08:11:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 86B83605ED
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 08:11:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YSdYkuzphyhy for <intel-wired-lan@lists.osuosl.org>;
 Sun, 27 Dec 2026 08:11:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A6ACD605C9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::435; helo=mail-pf1-x435.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VLpyh+gl
Received: from mail-pf1-x435.google.com (mail-pf1-x435.google.com
 [IPv6:2607:f8b0:4864:20::435])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A6ACD605C9
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 08:11:00 +0000 (UTC)
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8b4c8b51b58so2964240b3a.1
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 00:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798359060; x=1798963860; darn=lists.osuosl.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
 b=VLpyh+glHOP/sE9SSvTijQpetCUDI4u2XumpKW0bNrEZB+wPJKEIjX2HDIF6RqtRDG
 WiDwPpbynXpRxtQZxIasHoPTQuqKThpnSUH0wYJ2JbE7eOalDSVIcYz0FG2FNW7bfUpf
 erbKxD+vpvwc0R0P04tL0A9XtvmQRonjW9ccb+WIPAf/Tb6rlZPKOjnFLvyfA+tpkjM+
 mBdjUYUJVk9PW+PhF+sXe+Fr3iRFlyLoyjnBn0I5aUpBzajYmx6tnOsbTNAJSCZeC6jR
 Nazcv6jA6vF6QY9CCG4EPrprYwe8uc4G+n+dMJ/Wf7Sq4fVtm8X3bVxcrjY/7Af3AvtZ
 403g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798359060; x=1798963860;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
 b=kGtMJxTsb7kfhh5gtlTW2/RbsT7YntqTlBbjrZc+aE02fx+U2DMAlyRWeRcgkuQzN2
 I9jvcE1ylIa4IX2oMhit808fr38V9gGluQEwU0OEqW0gxYriEmbIhnEYV4wEXYAYdCb/
 jVdU5oOVZWmGpjxMXMR0Q0BiHufxmHZj+W9f9bd4CBXLRS8k+PQoZhO1WnjZZH3Cned2
 Qi9Mm8JcPv27ZbN4DMO3RvMKiKpxQyhuOecvM8MrkSIsTgxKsHWWeSN2znYWq3V47Rus
 duiHHkqLnjv5GzU2A0LhEEtr1UUXaRwv6nfhNYWy0ndIgajpprUyaqeMFXKzKDpXHLHp
 FhHw==
X-Gm-Message-State: AB4q+uF3YvtPhkjdPpueimo/2IfD7IttAYU/AT1SZKL8OpRqtbJTdfrc
 NxbYlAAgpSHgvbwy0CbNBy6h0PW1xcVzRkyK/35tevWE7G6JffuwCyFI
X-Gm-Gg: AZFdTZd53AV2dRZIJ7x7TtrzeOqjphKkZjJ4OpWLHo/KB3Gonci4T2yAOik7GOOBJiZ
 jHHicSssKV7PGCs/Bg6DfvdnfsCyE3shhQDwglEi+V5K6CTxcXL7d+YGfVTLoIQ0SS7lPRfp9Jh
 a30C3xi4zAJgajM/8xD4qt4oGnTuDXNLQYDSEnVpNBma3JdWvBqj/NK71s4LXpYqJ+P0VOMEEhY
 MZeB9D8ceHuSCM3h1TYW0Bjwsg1p/xsDsob53jK2Yqbc3A5vcheYprnwejHDm8/LX2HuaEm+kPy
 uXeid/+BZFBemhipqp59d1+WNGOEGCjIAZmyPHVCgSRAxjarMh5Qz4VdHDs6EhlB3E0cACO4zGi
 q99CTj5gZYBFXW7rAU9Cyxw5Cr1KfC/FezN4iIH8MDmIeQj/ei6n+X4+7QImHMmCB7TiZFAlz54
 B2S0KinW48rOOJvRdh1gdF7cuNatm1hSV5/WrffLZjXvxWqmdDTdbxVzV7yNxSYzPVZEyU+JIX5
 j/M8APaHWuHW7IrX8K8xR/6vVoXQ2Gh6eMabWE/5/DkbaBIWhgO5zc9RpuzIYooRDsH6wUWJy+c
 5rGKBQ58+5r5Hsvq9voMFoupQ9yeryPsBysYAgBAglBHIlZuDUN1kj7aQgNKPLPuZtQQgQeZusk
 qlit/hD4=
X-Received: by 2002:a05:6a00:2e07:b0:8e9:6a4f:6974 with SMTP id
 d2e1a72fcca58-8f274dcae96mr12749031b3a.20.1798359059624; 
 Sun, 27 Dec 2026 00:10:59 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626801bsm17752242b3a.31.2026.12.27.00.10.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 00:10:59 -0800 (PST)
Subject: [PATCH net v2] i40e: use 5000baseT in the 5G entry of i40e_speed_lut
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 27 Dec 2026 08:10:52 +0000
Message-ID: <179835905255.1311005.16515500901737978747@gmail.com>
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

In i40e_speed_to_link_speed(), the SPEED_5000 row of i40e_speed_lut checks
for ETHTOOL_LINK_MODE_2500baseT_Full_BIT, a copy-paste slip from the
SPEED_2500 row. When a user forces 5000 Mb/s with autonegotiation off, a
port that supports 5000baseT_Full but not 2500baseT_Full gets
I40E_LINK_SPEED_UNKNOWN, i40e_set_link_ksettings() logs 'Given speed is
not supported' and returns -EOPNOTSUPP. Conversely, a port that only
supports 2500baseT would wrongly pass the 5G check.

Check for 5000baseT_Full in the 5G row.

Fixes: 7f72d923149c ("i40e: Add support for ethtool -s <interface> speed <speed in Mb>")
Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - No code change. Resend targeting net instead of iwl-net, as requested
      by Tony Nguyen, and collect the Reviewed-by tag.
    - v1: https://lore.kernel.org/r/179682517631.1752025.8370989447810280025@gmail.com
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code.
    It has not been reproduced at runtime. Compile-tested only (x86_64
    allmodconfig); not tested on real hardware.

 drivers/net/ethernet/intel/i40e/i40e_ethtool.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
index 6a992df06fa1..5a4d3dea3f2c 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
@@ -1185,7 +1185,7 @@ i40e_speed_to_link_speed(__u32 speed, const struct ethtool_link_ksettings *ks)
 		{SPEED_20000, I40E_LINK_SPEED_20GB,
 		 {I40E_LBIT(20000baseKR2)} },
 		{SPEED_2500, I40E_LINK_SPEED_2_5GB, {I40E_LBIT(2500baseT)} },
-		{SPEED_5000, I40E_LINK_SPEED_5GB, {I40E_LBIT(2500baseT)} }
+		{SPEED_5000, I40E_LINK_SPEED_5GB, {I40E_LBIT(5000baseT)} }
 #undef I40E_LBIT
 };
 
-- 
2.43.0

