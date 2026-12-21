Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F6E606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 14:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=O21kC6sK;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PUXOJvXM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C5F4760697;
	Mon, 21 Dec 2026 14:02:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xWqVnP78Wcb5; Mon, 21 Dec 2026 14:02:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D45F860687
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797861778;
	b=pHxAs2ZLM4OrI65tii+nir6jv2opNMiGut2weO520Ajid+QE6gFd+5gqkffAdb3lJmtI
	 6GDtqQdhNktUOX53LGF7OBFanwG2y+8AJdbKW4p8DiGqTD1rteVYBpJa7pGrhd4RKI7k/
	 AB+yf3mQmYN02UF6iwkLwPBhVDydp/hesYa0Nt1BG6VcZAqcJq2f1wMlPWU8LA+PdfY0p
	 lhQEBIY1OC9KM87jISPZBEbvA7D6r5kdPeUf/r9Uq+eKbD1bQ0KFvo3IDYlr23arVFJna
	 TfjxH8yAQnBntlalBoFERugWbaH4jO3E0yHXsk5Fvb7YzQBBprgHVUNlvmE3ynhQEkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797861778;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XTmUQ73SEK3VHw3tDfW8kR8A8KR1PNJvexgaOCY0flc=;
	b=W2rD6hPxiWP+673/lc+Nm3rv0IGuvVCcICt8B9nFZZKa8vTUx83j9UamJ/EMX2SHCR/y
	 n3c/4hVxEve4Tb2bomWUh+RoQgEzWGF19kDD2XHkWSTzbE7iAbP774EmD8VQtti2pRWtz
	 WuhbfhWaw963vdc9So3kmVap61rGwCFdJRfpBt2QK5AQo3xFW4k/jjzClTK5S2xIjfbto
	 TkMVsk1mONvzyCm6GnsIE+MNFfQWmiLZSCZKHYnZ147Oumw1JfPnsC1CwUjhF96QeykC2
	 ZJDBX4piEEcjlgsuKAj8oY4XAzaQufwoIrGbeRaoOO5KmwGwDz6/JzXnm2B2G6rvC5g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PUXOJvXM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797861778;
	bh=XTmUQ73SEK3VHw3tDfW8kR8A8KR1PNJvexgaOCY0flc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=O21kC6sK/ZfEQUsryWQ+m5nndHgw7S+L/1+GjwvnbRs21/oreWG0GL1oGA0IX71JG
	 YPtlFBQbVnG0yVa3c/f8SZHjVtq7v66RdtiaiNoIHwLBM9nelLFYI0F8/gqbhavaAw
	 B8ARJzwjDotwvFYHeGKX8sZpP8p5zYrAkAdYJ2pdWTLoLYynv467FwgS/YhqpMsKe2
	 OelPJGh51xT1W7bB/RgQy0N18HSSpBoeY4dnimbEmtbsJ8xxmItFI4rKuOTqdV4uKg
	 iiWGV+167U+4UKASG5ofjmlOEYfyBVGThI6DfAkPdbQKyzasRtbls+dZtneAVWILqn
	 c+UmuF0+h9uLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D45F860687;
	Mon, 21 Dec 2026 14:02:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0BF4E105
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:21:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F20D560629
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:21:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yk1iBU1-2p-8 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 03:21:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C6D9760623
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42b; helo=mail-pf1-x42b.google.com;
 envelope-from=jjc@jclark.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=jclark-com.20260707.gappssmtp.com
 header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=PUXOJvXM
Received: from mail-pf1-x42b.google.com (mail-pf1-x42b.google.com
 [IPv6:2607:f8b0:4864:20::42b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C6D9760623
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:21:14 +0000 (UTC)
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8e1602a5d15so1570019b3a.2
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 19:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797823274; x=1798428074;
 darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XTmUQ73SEK3VHw3tDfW8kR8A8KR1PNJvexgaOCY0flc=;
 b=PUXOJvXMFChITpnzCyjziodyebXtIB1CAFcVQzNz2arQ4WAmUDu4u7C0bNtzftvYie
 5CAEHUkQPqcL2XNxdIB/J0kw2ADjLYzatfK3EitwutAJ5IoFuTIxdT6lx0kPj6IeKZS4
 qbq3HgDKYUnswWhsUcVyc4mta+ZEWvRStp//5Ih1M3MG8IxaIFbZEmbaN8OONXQV2CuS
 gEc635FZxFtZeOaGqNfo8NVrU6btonvhzsqjCNiUA0qR63st47+mSO+WVzE1elEyf2p+
 owlSiWffRJPJpVBgoIFESh5WP9N8/Qkk+4QkpxcTmzM5FUWv7UgxoSqxFXtqQYvlakbE
 PFWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797823274; x=1798428074;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XTmUQ73SEK3VHw3tDfW8kR8A8KR1PNJvexgaOCY0flc=;
 b=HUyEkfhxqNDhdyW8PZrYlir8er4/QcF0/o5C9BLf/AYSvTlc77W01uyvuxhlzPAXub
 0qWRSKkfDvq4DFbZNYRYFpNa5ftJgkIu1HQ7w0IYGQqQtH/gZKzOJ8vT7si+uVurywfw
 laJney9thn/Hsr8sf5p1uhsb2JRhlgj97zK016RkD4BDm3KWy8I3TRDQKeLcI88/sE18
 iQG6hv0dQlgXf3t93vH82hAdPSjPD/hCBBHhfHQuTmispkiMbqQGpXPyAvabLnHkUD/0
 ZmS8c7XUzBRH8Y81NA6VMzEAmMf2RUyHwrpuKaHzKlFT5o9+NQuD0QBT3aDjwppvJSrU
 qW2g==
X-Forwarded-Encrypted: i=1;
 AL+hErGjbZXEuDQEVKghovBICP0336oBh1QTH4mIlkacDT9fK0tGH7OyE4Px6xTDsGPNAc+Tr9RlINOXDlh3CQQftLI=@lists.osuosl.org
X-Gm-Message-State: AB4q+uH0No3ZXheB4hGNqorOiaAx3kpbrowDUf621Qjv+jeVTb4dr4gi
 Zoy1VHeMS8APzOEhWyAAeyqmgx93LR2gc+bTQP4K4+QGMOpXXVNPV6aNXUoO5oAJhg==
X-Gm-Gg: AZFdTZdowmoFEGZqACS4oNPfuYbhqm8+7kU5G5veyMQN6ZRfV86LSK4pQUUqnMzn5cQ
 +7+/sU3fQBJvrnYsrod4ZQN1k0P+2QQ2zPFddZOMuQPnIGjAjry8Fodvct0KmAuVgpQLdD4SMwi
 Ngg6lNsggnUZN2MbDJXMa02Vrz+dbUeIpjLDDb1GxhMPH4gMlt6N67dJ4SKUwNHk11O3FS6GrOr
 O5cF4F/3rxzI5fboJ2UUKSFxJXORJgBojiWwN+kxcb4vV7z4XhqHyVi9vn/f5JY1E//HC1M4WpD
 rbKfuP8oKVDu1PQyvpIAuE4eahV58i8dfVtM/V4JmWRyML85Koq7G31P5ym2s4LXdnyg10kEkzt
 v3Xg8ExDzcRorfDfXeTC1dU2lO1DNyKRhWBfNTtxuDlSETpX3xKUxkLZAT0YGWYTe6Dm1grlXZt
 qF2ImDu+LtNmLe+IQtBbnFOQA953Gs3LyDYCtSk6ALL2Hz3HOiYQLtz5PPJz9um2zgsAIt9uFrJ
 HHQukNw8hkVz1uJU4/apoKicEbORHH0DFQjxN5UpFCeJW4neaEM+7VhJG/kUgYv2lqoMOGZyWzQ
 2Dc657r1IzrmV2RHRzkyHPNMfqQorzeB78uV5DpCLFmwKqUEq3y7xms+GSR9AVRVVz2fTQU8onO
 mF408V7Th6a3uAuhxp6K3jpsuBfyWXNbH9c03/Q==
X-Received: by 2002:a05:6a00:140c:b0:8f2:36af:c334 with SMTP id
 d2e1a72fcca58-8f24612e601mr4123695b3a.36.1797823273673; 
 Sun, 20 Dec 2026 19:21:13 -0800 (PST)
Received: from cantal.lan ([58.136.75.69]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626ff9dsm4028712b3a.40.2026.12.20.19.21.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 19:21:13 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: [PATCH iwl-net] igc: Fix system timestamp placement when reading the
 PHC
Date: Mon, 21 Dec 2026 10:21:07 +0700
Message-ID: <20261221032108.2353905-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 14:02:50 +0000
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On igc, the system timestamp interval returned by
PTP_SYS_OFFSET_EXTENDED covers two register reads, SYSTIML and SYSTIMH,
instead of one. This was found on an I225-V while testing a change to
phc2sys that synchronizes two PHCs by reading each against
CLOCK_MONOTONIC_RAW with PTP_SYS_OFFSET_PRECISE/_EXTENDED. The measured
offset between the I225-V and an E810 jumped whenever the CPU core and
uncore frequencies changed.

Reading SYSTIML latches the PHC time, including the seconds, into a
shadow register for SYSTIMH. Taking the second system timestamp after
SYSTIMH makes the interval midpoint late by half the SYSTIMH read time.
That read latency varies with CPU core and uncore frequencies, so the
measured PHC offset shifts when those frequencies change.

Take the second system timestamp immediately after reading SYSTIML.

Tested on an I225-V (rev 03). With CPU core and uncore frequencies
fixed, the median interval width fell from 3552 ns to 1815 ns at
800 MHz and from 3028 ns to 1545 ns at 3.2 GHz.

Fixes: e5f020ad610b ("igc: Remove references to SYSTIMR register")
Cc: stable@vger.kernel.org
Signed-off-by: James Clark <jjc@jclark.com>
---
igc_ptp_getcyclesx64() takes its system timestamps around the reads of
both SYSTIML_1 and SYSTIMH_1 in the same way. This patch does not
address it.

With the modified phc2sys synchronizing the I225-V to the E810 at 1 Hz,
switching CPU core and uncore frequencies between 800 MHz and 3.2 GHz
every five seconds over 60 updates gave a median absolute offset on the
first update after a switch of 126.5 ns before the fix and 17.5 ns
after. The RMS offset over all 60 updates fell from 106 ns to 15 ns, or
from 63 ns to 15 ns excluding one five-update block with an 8599 ns
delay in the unpatched run.

I used an LLM coding assistant to help prepare this patch.

 drivers/net/ethernet/intel/igc/igc_ptp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_ptp.c b/drivers/net/ethernet/intel/igc/igc_ptp.c
index b40aba9ab685..1c85b3399b6d 100644
--- a/drivers/net/ethernet/intel/igc/igc_ptp.c
+++ b/drivers/net/ethernet/intel/igc/igc_ptp.c
@@ -99,10 +99,11 @@ static int igc_ptp_gettimex64_i225(struct ptp_clock_info *ptp,
 
 	spin_lock_irqsave(&igc->tmreg_lock, flags);
 
+	/* SYSTIML latches the timestamp, including the seconds. */
 	ptp_read_system_prets(sts);
 	ts->tv_nsec = rd32(IGC_SYSTIML);
-	ts->tv_sec = rd32(IGC_SYSTIMH);
 	ptp_read_system_postts(sts);
+	ts->tv_sec = rd32(IGC_SYSTIMH);
 
 	spin_unlock_irqrestore(&igc->tmreg_lock, flags);
 

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.56.1

