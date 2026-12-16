Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886C0606A33F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pyd1BXTV;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Wnb+WSOR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 637FF80FBC;
	Wed, 16 Dec 2026 10:22:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8pLc_sclVCo3; Wed, 16 Dec 2026 10:22:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BD891810F5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416554;
	b=juCxwfD+TughvP0vOtXwqsja5/DQr0qZHj/SNExco24OThg3Q75747Uj8MZSUJv/cc68
	 zTVdXlRdhzzbqW8+a6Am9m4Z0tk8LSIWI75x7kxrCCYeTR87K5j/paitUKcELFe94GydS
	 YOA45nAAeuTRGzqla+3MSjXNfACT1XGG9F0SpxNl1I53My/8Nd0H14G0fPelj7ztrNlr9
	 HFMDgHwlePC8lanUqQnrD7H2yu1Cv+qjGXQ47RmeWCVYyRTa/ArlTYng+FUe0pY925Nf+
	 fbYuAdL9quLcAxVcbxHvJfhn+rqwdQbUvUF2NrPLbE6OpH1w3TCCgq8x6VvIkxdc2Vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416554;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=IKUqrx0Mlmcl2xK5n0UHGIFrltSCzT607VMcr0ESx4w=;
	b=DSYb9YNG3KcplCT1AqssirCxfzpHYHwuWm27UZYGM1FKyF1W2bNvjbirJxelxak2xszU
	 e7089zdAA6ichnv110Akw5YJl7vw1BXBRAGKlMozu4DI9pwS0AvRev+H1kzW8hZ8UHdYj
	 zbQZE3RZOsq+Kf2ZfwQPKqu+Ae4CBxXOOl9V34YhhL/4c8KUPw3mg2TGPFq9Tsa504axG
	 YTa1asUnsc7mEMyA91YM4jbJ/Q9Os8rKJnS/IW0KwkoClj/UwEMm2MP2Vv1Fh0/xzMfmA
	 bS4R/CK6q3MuEOQztotTIEDrxtSrWvpl0dDSZP2hFvDMjnEbC7Q/SFdIQZz3XUa9cSg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416554;
	bh=IKUqrx0Mlmcl2xK5n0UHGIFrltSCzT607VMcr0ESx4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pyd1BXTV5o4RsjyHz6Pk0nTtld+//wGYAA0fXaqFR/3H6u0owUm3g5vW2+f8bcWr6
	 NlcVRuCe5rjPwR5XuCgPIC4n7NA9/TSsu27RDUiQu4rAiekMAiRRxUsoKgrzY4cWNE
	 lFOl7KTyeNy8EZUSyi7ZyX6XA4sanxn+t51tvCAt6QUZQtyDIUfSYbEYVHt7l+ipdY
	 wc/+lWXbpdHkoUm1HityMATZTKhOlsiHT/xX0kkGzF0SEwTAdLwjS4ibqo3pWh+DzO
	 mQ/Naxcpck1719k/ErhCZ6G0yxRnZRuDkmud37sIbdTR/29b/7c9CvkfnSsm8z6hi+
	 iP88rSL/TGLvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD891810F5;
	Wed, 16 Dec 2026 10:22:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 96378111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 79BB240103
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cZ9VxOqZjX6O for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:22:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4E019400F1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::210"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::210; helo=mout-b-210.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=Wnb+WSOR
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org
 [IPv6:2001:67c:2050:102:465::210])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4E019400F1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:31 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jq92r26Z7zFqYM;
 Wed, 16 Dec 2026 11:22:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797416548;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=IKUqrx0Mlmcl2xK5n0UHGIFrltSCzT607VMcr0ESx4w=;
 b=Wnb+WSORg4yI2pQb3mz2e6SbrPZbsu9KdF8+JGGqbC47NRT1kbTWfjxeUHeCrbaKhGLaAS
 YodxmUihOOq3Kfuso+zhACvYJYP8fmYpdE1nIHVEud3Ct+aSo7zUxoZ5dE/KJB0//9Ly/+
 xONFkgg1LtuK/XQxF7eof3qs8JcMu13lqw5hS+RD1BbukVpBIdbRhdSSqTNX/lQ4A3wTFs
 1/Xj7ijZQlLt1Hnbw2VwWDf0vaeYqFtzwerIYZsDg7u+s9NNUJzuFuEXpl8jIhWaGGgSYG
 hwqGRVnEseM0Feghr+wZRHx5c+4RURu6G0CbfSDUFXGbf7xADCMCs5PwD+bcAw==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::202 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Antonio Quartulli <antonio@mandelbit.com>, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 janislacis06@gmail.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de,
 maciej.fijalkowski@intel.com, hkallweit1@gmail.com, joe@dama.to,
 rafael@kernel.org, sven.auhagen@voleatech.de, netdev@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v8 6/6] igb: only allow runtime PM if the device can
 wake up
Date: Wed, 16 Dec 2026 11:21:59 +0100
Message-ID: <20261216102200.2576340-9-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179726492490.3136.13972234952777317949@kernel.org>
References: <20261210153450.1913294-7-antonio@mandelbit.com>
 <179726492490.3136.13972234952777317949@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jq92r26Z7zFqYM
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> This isn't a bug, but the comment gives only one of the two conditions
> for rescheduling the suspend. Should it also mention the link state?

Both comments refer to igb_runtime_idle() and its conditions in v9.
