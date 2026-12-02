Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BA2606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 00:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=qjcbo3u3;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=X2X8pwfB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB77A81F3E;
	Wed,  2 Dec 2026 00:21:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uC0dIiKO6z6H; Wed,  2 Dec 2026 00:21:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 92E9E81E58
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796170916;
	b=qgI3hr+kxTH1uPJPLscVpspXkbRFRtOgfuEkhjL38TvzaUPVQxGqvGZ284JwGp3hIdi6
	 qcZ/FuUVxOL7UDu0p2fjJcRkvgA9LINpk8eUOWTbXe8Tqbo/EvS7jySgXAvhcFk1oyDsb
	 o9/ogqgmb+fFbh60zB9jjeDz9pbXIF2etSkaxcXGR5MLt4rXIUbw0mLA6UoTiGhxBrMCu
	 ID3bP0jHnp1lCZOXc6Bxyf3NFKZwBLHgC0TXaq4yrRHHB/CODmTxNlv4q0ZHfmI9mOcv9
	 WktytkfT6StGPWQxRvvZT8ZpnGO6juO8JgJYpA5DIDPspVw+NSdclAX+vPS0zIk/Tmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796170916;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=UPFn6FVuB4FqVOJohqEwI37Em/SIgS5z3j3dc/ksgCo=;
	b=lKASY5vmlu1cYCmRbCC1elViUKHeKhsvXBm7gv19TDTiJtij4MeDT1rUtRZNs/bpgR75
	 Yv1c9kR3NBB5WLFp9sbh1LMxaXt6unVzus70Ec4zRGPk0SfBd1hkgRIdzXFf9dRvL14eY
	 ePC0KE1S6eTV36eW8aEoFHcvBacsctOHEjFBe6OxtVONSTwpQqgxyxiG06ZyO3caQzESb
	 wFcdEOkMlxVs1IOIaxXPDnPbUYstslijPCQAAbbJDlq5ZQLQj29jG4ZWMF67Bul1AafuW
	 YSECboG896MdRqKIg1XHnoglDfdmJKb3ihwg7k/a7QAqipTVoafNVcLQ8vbFsvtqPYQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796170916;
	bh=UPFn6FVuB4FqVOJohqEwI37Em/SIgS5z3j3dc/ksgCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qjcbo3u34pMv+OMuwKMiRtbL1dbzwbovFFTz5al1cUtGA7xRvYkVjAY+jdEQHeE4N
	 nAtTuHts+eAukA8rmejesujS3ZpQl/MFCOXZr3D7yZq3y3NtrWS1sKu0pkx2n+3tcd
	 ZUpbxIRsEs8FxeQcq97ROJsXVWqFM8oOzKcPO4vcxTvJaeOvQ3EE8JNsEERdbIg4nC
	 EaBKVPJnPwnoEVkFIntV2PJy4lDKnuE2kEJnyfVOjwNpv2q0lnORZ3FY3l1xQOS7uk
	 GQEcxeQvP7lGwAlyQ/LXi6uPC6Pefn1T1Ie3FBF0fEdkIvWj2nXMbOWNsloMYGLa6f
	 ZP33a9cG+wP3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 92E9E81E58;
	Wed,  2 Dec 2026 00:21:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 72F05472
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:21:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 63E45408B5
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:21:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PJv5nLRrivhe for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 00:21:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1260940508
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=195.10.208.52
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.52;
 helo=mout-b-203.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=X2X8pwfB
Received: from mout-b-203.mailbox.org (mout-b-203.mailbox.org [195.10.208.52])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1260940508
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:21:53 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA512) (No client certificate requested)
 by mout-b-203.mailbox.org (Postfix) with ESMTPS id 4jfJNG39rRzLm2s;
 Wed, 02 Dec 2026 01:21:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796170910;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=UPFn6FVuB4FqVOJohqEwI37Em/SIgS5z3j3dc/ksgCo=;
 b=X2X8pwfBVlST/1zFPk1DQ8sj11utSmNYe1C95SKAbUXoLMPvqgIzXdB/2Lr8ZGVGuuiXhK
 ozwxiGVmGyI1ONIUeN1sf7z01ySLXcBvHcEX5ksgJyriw6wqXgujnhbNWg9n8HQAzRCAcJ
 gf2IxQXftVA7nXNM1KQ+Jk1DXQZ3V1IQ8AM5cfwXBjU4ayMUfnfY61D4n7ioWQL4ZHP1lP
 qXAh0SywlyqkiOrYqCorpoJUD/ZbjOJX4ZhL8EyzR0MHtgGdU0ut4Kck8wZcLYRdddXBax
 WxFM6bU/Rf2XpdzspESbSnWuRNY/8zF0YijsmNI7+YRk3TkKKNHU+DXR7XQQCw==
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
Subject: Re: [PATCH net v6 4/7] igb: keep the stack's Rx queues that still
 have an XSK pool
Date: Wed,  2 Dec 2026 01:21:45 +0100
Message-ID: <20261202002146.3136938-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179616363905.3146.10706452251262063361@kernel.org>
References: <20261130213740.3323814-5-antonio@mandelbit.com>
 <179616363905.3146.10706452251262063361@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jfJNG39rRzLm2s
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Until the next open, can this leave the stack advertising Rx queues that
> have no ring behind them?

Yes, that's the trade-off: the alternative is a pool that can't be
disabled anymore. A copy mode bind to such a queue in that window gets
no traffic, as you say; I've left it like that.
