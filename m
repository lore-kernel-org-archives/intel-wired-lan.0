Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28EF606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 14:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=WeuN+/GV;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=1eXt0fOy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9942240D29;
	Thu, 17 Dec 2026 14:04:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AuZuK6Xb6nKg; Thu, 17 Dec 2026 14:04:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9E0E040CC2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797516281;
	b=UJqlfViDNI4IJHjaaXsasG9J5pecMCkjqaY1/xQPPdhClgurhnDYsiOeVNywQ5NcTKST
	 zULikGDtXbUquDdJn92E3K3aDNhfIn19uGTuNqFfkIeN6tX11dvYlGPRVAe0i6U6r25IA
	 yHPmdd8IxEnlW4usUUqAMOwkej8S56cl91koumfX+f5OuaToo8CHE2G8ite6uJQbIOesd
	 +Eh9h9LNsz94aIOz/mKxXC8MU9uk8jOsbc+ukn2wN1/urGUGgVNuaGNwtaqy0c4r/RmE7
	 V2XU9AjWAoJFlfbySb5NSK6lcmTd//vNLD3Y0Jz90cNtT+2BWhOo6nP9jBe1sEip5Ng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516281;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=pjxhpU6zt8JxEQNtJq4gdkeQBuIco7QGZY740ivote8=;
	b=UDcQB1yoEozxM+Lx/GR9fyM3PqHUrCfAFI2CGw7WjyrPWTLx4o69bDBs6S/uLfIRxeYD
	 Fea6q0kUXwnz5pQj8iz1ow411rP4YYyuPPzHL8K4xDiXZn4lgDjYSvpQUrS1Xzcsk+PTZ
	 WynjSfkLVmG8rY3k/xnxAnr5AV+kXE5VtEKiqJT80YyeACAyu6wtevqPPr3287jNitSOX
	 b0qRi7lbKYtG26MR0m6ylyEw6PAJl1G6Q7OSziZ/pNPd4q1y/O2uPMAOPvhIrcYIuu+de
	 VCjrwbA0gOIqAcSyfsDvc11cIR7Dy/pgj+x7zKhTfue3ddQGGSq9SjoMaV1Wl/fA79g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=1eXt0fOy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797516281;
	bh=pjxhpU6zt8JxEQNtJq4gdkeQBuIco7QGZY740ivote8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WeuN+/GV3yhJDMk3XHuDu5WgGrcKE47sNDATQfIaFvRUdYqDRJQYl2xdRLScikMuc
	 ZDAVJPEAWIvagUnkebNncGsphupa13NYKBK/NWNvRKT3rfiQPhSp7DEmzKYEfK9zUk
	 uEZsfxbaIKDyKYjczXA+TGGNl1iXUooiRnpXWYrpHyHqFchXWjb1oXs8pO6OGtrltk
	 GIew30Gd1NmXIydjtEBbgDZqGMDO4+EXylBkF85LL/vyU7jNmwfQhBBFwJcXk0chnP
	 af29r3XOdN6xsX4FHMJdaqVLsfpRawn1hmE5T1PRUoU1XdT+AfW2uOfWA717LnMD4I
	 ZtD6dB1nbJMNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E0E040CC2;
	Thu, 17 Dec 2026 14:04:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 69C5DF3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:04:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5B35B40CC2
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:04:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lam5fOoyGDHb for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 14:04:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5CE3C40CBA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=195.10.208.42
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.42;
 helo=mout-b-112.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=1eXt0fOy
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org [195.10.208.42])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5CE3C40CBA
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:04:37 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jqswd3Y52z5wpF;
 Thu, 17 Dec 2026 15:04:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797516273;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=pjxhpU6zt8JxEQNtJq4gdkeQBuIco7QGZY740ivote8=;
 b=1eXt0fOypPSAWI6/jFJk0m5bAvbr+Sx/IJt2ElFd4srxAFgBNGbemInD7V1K92AY0VNW7e
 K/V80SfheQMrlYjfNEQ4KWuqhiNXJeXtRiJyeC/oeJqv6Hwz35lzsPxvhuAVsm1tTRX+p0
 2mlYeLa93nxY8kZwFmFp667qyvfUZjVLuC4NLw4EvwKtgNg2K4T0zEE04LpiCdBvceYOD0
 TpJtCPzs4VYsKQiuhBm6LPt9AbFt+mVCgd82uCYP9iS4fJC7kzKupEsqN920p4k45HNqKc
 vHj3O7SJ2gpiWM40ydt3cehnMWqbe5AOLeSHvegmXRZRvC7OfoTsaCGuORIv0A==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::102 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v9 2/6] igb: resume the device before changing XDP or
 XSK settings
Date: Thu, 17 Dec 2026 15:04:26 +0100
Message-ID: <20261217140428.2215580-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-275040@kernel.org>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
 <20261216102346.2580138-3-antonio@mandelbit.com>
 <sashiko-outbox-275040@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jqswd3Y52z5wpF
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Does holding rtnl_lock() or adapter->rpm_lock across
> igb_init_interrupt_scheme() deadlock when MSI-X allocation fails with
> SR-IOV enabled?

For system resume, right: taking RTNL before igb_init_interrupt_scheme()
was new in v9, and v10 goes back to taking it only around the open.

For runtime resume, the deadlock predates this patch: an RTNL holder that
resumes the device (ethtool, igb_open(), igb_xdp()) waits for the resume,
which then waits for RTNL in igbvf's unregister_netdev(), with or without
rpm_lock. It is the same RTNL vs runtime PM problem as the suspend side,
which needs a runtime suspend and resume that don't rebuild the rings;
that will be done separately.

> Can igb_xdp_setup() skip the frame size check when adapter->num_rx_queues
> is zero?

Right, fixed in v10: with no rings the frame size is checked against the
largest buffer they can get.

> Should system resume avoid holding the global rtnl_lock() across
> igb_reset()?

Right, v10 goes back to taking RTNL only around the open.
