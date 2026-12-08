Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A56606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 02:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=f97nhWjI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2bM5Txs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C40D880F38;
	Tue,  8 Dec 2026 02:16:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tMqAQwkPtcj5; Tue,  8 Dec 2026 02:16:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 45A3E80F86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796696209;
	b=jkeeHNdZgmGqMo68Qx70clypLPaa62wOQsVnLVjxNqrTYAWn01DSMzpIz0IsozOsvreQ
	 L3iY6OvJcQwH9dk/X4MFyAZPxFbLbj/tulH+ZcTkd6TobI8HWLmKbv/Xk4uu+ck6voDtc
	 M19bFTzcRiw+fF0iASV4mUJ2WDefUb+uH+ivowcXJv8uhngtiHrBd578kp7WHrhCVW3rD
	 i4R6+4baXgI+JDCzfFrJl9wMBW0krVBwFfTUKwvuo1+SnZ63LZv8pjYYEYLRc4ewSL9Rs
	 yPQ9mJspaAxuyuj8U4MHiPHCi2bFhn39rwqhjNt1pSH91HMf9W4hlJphXMl3T4ZngrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796696209;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=n32yEaVxbfCXDj1mV9Hyrm3JwSH9SQbrw1EpaS31HN0=;
	b=KO404OKWRb9oXGOobdHZdidrvjrVIayWlqQm/p1wyqRSRpJ6nzBxMTUYMQ6UddRObPQl
	 t4f8PGckkJuX2oWSun6TlKgS3U1CTT26sD/bbk9rYLw4IRCupwlgh525mHJSHY2qN/n/c
	 MCJ+szn97seTg5XK1w56tTDEbjGHFW/Rg9QOpEf79IMv1Qq0jEwc02bxudQpjCxtamHSK
	 Nn3JAWOiKFoReXlKWPci+H7+escQtIvVFL0pH/lEbA6FfasRqw79voHKq2LgFyGjtz918
	 Su41Ko9RcGzhgReKojE1YRjxJ/41Yb/p2l1BTywki0ATEcguI6CAzxfaNiCK5rfPOiw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796696209;
	bh=n32yEaVxbfCXDj1mV9Hyrm3JwSH9SQbrw1EpaS31HN0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f97nhWjIY9ZVz1XtXz2DxWv1nXWPe/aJK+ouQ3gTK6/OEJq8ROTaIAZCImOJtBbR0
	 UHUDVmxUOpsrBmSkzd+jEHiBTXG4/rScFhjIh2RluDvbwLXIgGf1KtgL+oDYpv4cKM
	 2KSdRh4fOvmlarx9AKy0pqIfTyL+M3XiVujHADfbb6ENEoOsZgZIyzbHXMxgGrBndo
	 WiMW+6w9838CCafT2ZddFB+VlY4eYWSNXuwN9V9IPbk7myI0aDL76Q1Ef3PNq+pkmH
	 WqinmZjJRLGTULs55l47B1fsFWCsd1RsERCpJpYwnT5Ng2NUTZ8twA5sVlL91+m0jw
	 bxVp7SwdhOrbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 45A3E80F86;
	Tue,  8 Dec 2026 02:16:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B03195F
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 02:16:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6019B400AE
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 02:16:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 03I9uN54yEaS for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 02:16:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9AF504007E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1030"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1030; helo=mail-pj1-x1030.google.com;
 envelope-from=0xbeac@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=x2bM5Txs
Received: from mail-pj1-x1030.google.com (mail-pj1-x1030.google.com
 [IPv6:2607:f8b0:4864:20::1030])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9AF504007E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 02:16:45 +0000 (UTC)
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso2487278a91.2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 07 Dec 2026 18:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796696204; x=1797301004; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n32yEaVxbfCXDj1mV9Hyrm3JwSH9SQbrw1EpaS31HN0=;
 b=x2bM5Txs3gSvV0epzSjojDtTXiLOSTmgoMc+7g6tfHzV88q2YdEvpufiHXKP/nPcfL
 6j12mGEiy4od/9aTNvm0m5/oBzcSQ0DSoGaMMPKEX4SnPvRkgHWw9TIyfpytcybByo9O
 K66xxjserVhII7nn/+0m8rl794830edYyev04QVuaB2xc7F9g9C/hM5ZH/7IfjzGGwG0
 It7X7qXn07aNQ477GBibMJhPkjUdjeLXf1u3AyIE8pXlBOEz8gMNBaJA5UBopq8uF24V
 FeH7rmZhuTDx8Cat5mioYdIq1r8V8yyVIQrP2po16h2DjNgElQLQczyQDRSb7k4Q+u9n
 /kqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796696204; x=1797301004;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=n32yEaVxbfCXDj1mV9Hyrm3JwSH9SQbrw1EpaS31HN0=;
 b=F0exIz8RHzeFBPR1p/jubLZTZ9IlTgkl7KmDHXyZ5Dc/DvnomH+5d2URALh3Pbg9uZ
 7EHeGXfq7JGf6mqUpKu2gkSJiKjozCSboZsY+G0QQ/mBpYL3m7XwM40IMxO1xDeEpLRE
 YneJhGaOkS2bjt8nKDK/axr67SUdi8wZcQpVLD7ttdrODpeERawCFxTD3U4wN6aYNZuX
 jWPGiGZ7peUnDbl00IocSHNRVK4Xae7tuOp3I7iv2Tnmvc/o+swLHFgVBQNX5l1fwQui
 ApYTlCRAdgkHLVuEXJRN35Z8mdLC8Pa4ulCqQTkFQqYShgXE2I9bNCkc54/IiCACHiDd
 Y/kA==
X-Forwarded-Encrypted: i=1;
 AL+hErE5NY7twH/aqVwrmuvqvAKtmrZhI6wa56jsik5u5HJ8yZOpnvMNzmhQra9jtUY/eQ8L68w5Xeff6DhJm6/PYUA=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFjaiKlu6ADYHOvgq/e2yFKEFqIQBiVuXBJyB4j+212LCZRRcNk
 ozRoZe+Hzra3jkR6HgTHro6fKdLQbHQWIpO3MV11tryfwocArjLXjqjS
X-Gm-Gg: AZFdTZefuv/u0hWHpB3AbOL/UWmyo/zbC8Ajdp541pLuOD/F6nZ+b693XAVC9lewa0c
 TYA2CdiPd18eoKBoOeMv1NdzKeVaBhVWXJo18UZvisU9p7RwCVJsvpeIP1VYJst2K9ztWPzjiyY
 ka9NVUebv73QtxDqz7PvdDGZQY6DvaILQCawQmK5tHejQYLbvuqrttwQssjYk/znjjN9YzsLGIU
 SqJaUXMsnEwrBbQ/LM/DWKQq2GSBLphxrbkIIIvAD5QRaZuNeyu1/S5gPprOBNP6/T7QFAfpaoo
 UTZdPqQ/oaQFglZK7He75iG3UnT/tqiuagHemH2S5TLuxVyIo/H9qss614ol8QXhDIaPhnZJcCB
 lPoPBqZ7EE5PlNRYP1iBToAXK57Lqr8b10Ax+etR81NH47Y7DcL9mEqHmHGNnbTXLHuLctlKuNY
 StsKch9R9NpUgZm777eblamIK4oOftsVsHbHM49w6bS9pAYE8Ht0+IdHC2tL7WVNlzZxOA1x81Q
 SmHxtdqLTA4f3yi3wZMUWela1YLK6u0SRPIUwyXipAegnqcGpxaYe5vIdBd66ErTsY9XdVwlFn+
 lfYJikoB+B7WSw/VXA+GVhIFpSsrCGQ4unxx
X-Received: by 2002:a17:90b:2ccb:b0:3b1:bdc8:c32b with SMTP id
 98e67ed59e1d1-3b5e06a49femr12580918a91.53.1796696204500; 
 Mon, 07 Dec 2026 18:16:44 -0800 (PST)
Received: from dell ([58.246.183.50]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bdc7e66sm1594408a91.11.2026.12.07.18.16.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 18:16:44 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] igc: clear tx_buffer_info on setup failure and check
 ring setup errors
Date: Tue,  8 Dec 2026 10:16:33 +0800
Message-ID: <20261208021633.4121609-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179652711699.3307.16411516795629618133@kernel.org>
References: <20261206031215.2280320-1-0xbeac@gmail.com>
 <179652711699.3307.16411516795629618133@kernel.org>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This issue was found by static analysis and manual code review of the
ring setup and error-unwind paths in igc_setup_tx_resources(),
igc_setup_rx_resources(), and igc_request_irq().

It has not been tested on physical Intel I225/I226 NIC hardware. The
patch was compile-tested with W=1 on x86_64 (0 warnings) and verified on
v7.4-rc5 in an x86_64 QEMU guest with CONFIG_KASAN=y by exercising
dma_alloc_coherent() failures on Tx and Rx rings followed by
igc_free_tx_resources() and igc_free_rx_resources().

Regards,
Yuansheng
