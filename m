Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06219606A338
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 06:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=m8QVLQhM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlXZpgkZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DBDF84052C;
	Wed, 23 Dec 2026 06:57:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i9kRQvMft4dS; Wed, 23 Dec 2026 06:57:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 19FEE40576
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798009060;
	b=XFMrmMvl0pZZ9Kk1ZA7aOEXbKguFgBCj164mZVM7N8PxTeOA+Fa7C+ccKb0UlzrubCtG
	 fWdTL2TmuzDvLY0mTQ3g7irsvHJlKKLzgboI62bZ7RBFQPtYR2WVkMuyRolMFZWcTAdmx
	 5Tq924+Zfm1wnnNObqPKVMqXnGaUDPku6aTa+pqNVS5SVHmOpb1yV66Dvv8I2l1XQpM/l
	 XWddWLJlclJnSMGYtQHWqtNSw3hHKvyxBibXdFQ9qFshhvVOSYF03AfJvDdRFegApYOHL
	 aV65syn7lzWuObmS+ZESeLCXy7koD/9szJyUW7Zk/YxTyFSMbBbBuzkMtu2kF5l8jxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798009060;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Subject:From:To:Cc:Date:Message-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
	b=D/VGZtYk5ENi7ubqUelg+tjcPNEvBHBmdabV73USiGf7Udj6/doQX/rlgncAYDeJSV+w
	 AsqceMhvvBLz62GSu2WJdNoBX8XUd5yPglMn4xMJynRKeS85O/+78Lju50tLABsTMWn+e
	 87PW3pUjN08TQUOlslJJ+tpAmHX2pqHZqs/+MHC4wpVKkc3+cwy8T+X3EAqG6akysqkIY
	 djSH/nt7cF9hzHCmiwsSKZbP93QpIrC0orxAS5tNMpGh7iiPM5y70lWXpLIPq0kE+/Ph7
	 bEVP8Z1JeanzVjRejOig/GF2k4BDkneUHeYK+7RvLHA3PTAea13INpRWAM+78pSsDnw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlXZpgkZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798009060;
	bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
	h=Subject:From:To:Cc:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=m8QVLQhMcYp0vMM/tCVu92pVLIvMKeCvEPsU4mMz+iZPhAQAPd1FZ8V2YDLmrmSrB
	 fVHa3erN7O/Xincl1oI6wtq3/gCLHXA2ylB7xKiFeokwyIizpKIbz4PopFuQmXGoIm
	 XtzUwvQI2Q6vpXlMtcq0qttdUjyiOxmoNEAbLufmu6sKHce/jH1cEepfGaBoPnltUq
	 Pw7WpNIj+q85UsI5lZn7afhGhU2y0xY7m7NXBA6P3BwDuVgwMuF1887q4RsZxrE/ay
	 kfX3h8QxMqK+IXd8giz979IX+JYDlRT76kefH2+92+uqe0QjOHxuaVmn/q86raZcfs
	 ngdgFX1+TI2Ow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 19FEE40576;
	Wed, 23 Dec 2026 06:57:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 86AEE105
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 06:57:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 77D824052C
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 06:57:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IFLfhGLK1RNc for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 06:57:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9C63440526
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1030"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1030; helo=mail-pj1-x1030.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=OlXZpgkZ
Received: from mail-pj1-x1030.google.com (mail-pj1-x1030.google.com
 [IPv6:2607:f8b0:4864:20::1030])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9C63440526
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 06:57:37 +0000 (UTC)
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so720549a91.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 22:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798009056; x=1798613856; darn=lists.osuosl.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
 b=OlXZpgkZGUihvQ/tR/uJMfckZHVV9YUYCsYZmHLZzcHteLTjAt1MYTZHmiHAvATSYf
 6FWHZslxgnLKvH203hgm53vnbWYSqoyp+SsrtmXW8K6wT2twNsC65A8TIGkvhrL5n3OR
 qTJOd1+X0FUyjz3FkwLFQOtYsMKzKKJarBvObHJuAGFuF3Y7FBvS0EZAMxOcv/fU7THe
 jSHzrwasbmQAjK+o34Ei/Yv2c4Q+WDSljSTzMQA8gdpyDsvK7yTZQZYKCJmMq2B6xWj8
 2ZAk5jDnzdrrycUjH2KiAkkucGrMXlTSWIyJ1pLIhhtSGTRYyEoAgVKC5BZSr88zQ5du
 mz7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798009056; x=1798613856;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
 b=btPC3zMbsFb2w/dJLdNn99CiSfearqsKxMKtqNJQVaRUnLmtj7Dxo3K/VbtosdKJQI
 TeJMAc2tVfmjAs3KmO0nrslwCNGEqdYli1SHmYeLHJuiVl436kDzb59KKczf/lLp6p8q
 aCvhOIsxj1jI5t+2chL41yxn55j28mxDa6BzjudCf3PUE0t+cGW7fCCgEkQ6cPVvHr3C
 Zjuq8goe4KTmG6IiUZhfVkXtp9+ppVXlha9L/L8g3gbPGJTDXcQvgoYNMhx9nrQ9c+gp
 vhlTAVC7iZ2SYjMyKEIrb8wxoCGAgI6mt9qIekG+Se/nQcR1XQ/fozI9EB+LaXfhVM08
 SaHA==
X-Gm-Message-State: AB4q+uEYPhp/sA1+gk2gIiWxl5AYWo8Ku7FHel0umemIaRNw8kRaY5s2
 aZzOkMxzH8N1z7g4nSzmIOnkx2lUcpMFVVwxzDrz9KbxBrvpPXm1auXg
X-Gm-Gg: AZFdTZdBWHrxeDIhEnB0Qp/WtquXQ4synGS9PK6Sn5XBrkeho9BWz/XEtIfJGu0B3A1
 OKV+bxSgZ6Ly981LGI0Jt4SVk12zaaWWuGLqTTtjawBItEG2JpOfp6bmjBs6bOqewlxLm/Hvui0
 5cHoTaGJBQnXOwHhd1LwDiJMenVetD6cuufTDeNIB8YPrq0e2xM7XHG1DozLQwDNK4INCFUwXE/
 08QAuRCAZCbfiIcL/hT1kYtwX1sV/lQ18ZcWsAlVKRDQ32O+837PTUmy1+iyCHUb9yE1nHr5cIR
 tHv8vg7uzWw+eWg1/xByA0R8GBUtNhFJa99E8EodiMEj7Xqgh/10mou9c7Ln8KFPEBLHE5dhYB9
 Uk40m2WVE8yVfA7XDdo3zHgQm3orQdPgxuxdR3eS2JORaF2B+vantKezLYpqLFCIn1ju5oUaeJh
 BjGt+OkMHxM6OOTlb4IxtV+hjsg950vQe45zaLqae0nNM9TkE4PST7BjtmqcgbQAjyRElirgKgt
 rOYuOcxfhggvK6RR2ThiDeYPhpaUz47iQWtTFu9VMsmuku0N2jWuEAPsPu/tBM4Da5LHFPP6WNP
 9lx98dMxIMGM85LQzj8EIiFkcuzsh6IKfi8OCA9ayu3R2kHjpGtfP6Yz7mJzog==
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id
 98e67ed59e1d1-3bbbb7d25aemr3966453a91.41.1798009056213; 
 Tue, 22 Dec 2026 22:57:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6afbecfesm16978779a91.17.2026.12.22.22.57.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 22:57:35 -0800 (PST)
Subject: [PATCH net v2] i40e: use 5000baseT in the 5G entry of i40e_speed_lut
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 06:57:29 +0000
Message-ID: <179800904977.3077066.6525293371320369516@gmail.com>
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

