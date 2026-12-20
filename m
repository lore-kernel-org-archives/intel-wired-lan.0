Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3AD8606A32F
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 20:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=rRaU7s4v;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=H8NPhdnr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C0E7360613;
	Sun, 20 Dec 2026 20:27:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hvvQ1idMGpkh; Sun, 20 Dec 2026 20:27:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 37F3160617
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797798426;
	b=VSL8jdKPlmo/w7ikbNWrO2MQxMt8/56U/Uv2IBOYtLGufIKFeoEgiwh7eki4HUNnfIRY
	 xGXmsTLL58aAMj/CSbIF2PN5dN4ktYcecza+RdUfkjKRzbZe4DXhIIgk/PahY+UyGlIk1
	 StAaeCCuFvyXBysOD7DcOuyPOuFgY5BZdoTiRo8+srybNxWlVnQzqJA51KJTwSSE/3gqN
	 /zCEqYFtN/P+1mflph2EKvXToftix600dxNtQFRsDxNBE2Ly5EyM27aZN4+zYLt/CKro7
	 8764CWhFxcZAOrOyMQgmeP/NQlp8dinI/I1LW6oe2FpYtjZd3F2TMpOGC3dIDyn8B0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797798426;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ZzRspzj4iwEpH29wj2oKAh61h+UOqOIwcNGDdq182wg=;
	b=LKxBNHJicC2MnTAkojULR7Vkw8XqPrFRZDEciMrOO9fedBgc4EAoXlI4CEgRy1EqRNrq
	 RKwtZR3iyDzJSStfrA6VBg/TACdvlRzvGNXMfCqJJDijGGW7sWcpIk+MGUVnPxJVNW4IX
	 C+lItTLQeKaVwu6xj/AnoGiQqgW1Wgvd2hdnEmd5j2q78pzIvLZfg/ra/I/aW4TyRSBv6
	 3S/Ao4d3KnpmfFGnByO1fYUApbG7zoHfVaBogp9BtrThibNDtp+hXUpbYWk1dwzo1pNFU
	 XHMBoQ4dCr+cd0+hmAtfk0KvVFhZbMREZdOXclY5l8vF6nDT88Cn9kI/FU2y5JDZBPg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=H8NPhdnr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797798426;
	bh=ZzRspzj4iwEpH29wj2oKAh61h+UOqOIwcNGDdq182wg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rRaU7s4vOoWkRLiGeklgvLQV5eU+XCP8HD5uM2gLwQ/J0MM0Gt7ElZ5wtqwihGoU3
	 BSHqe92mgQ/BEw0ywwEIHRV7Gt7kXWRG49IMyASjCkBLWb7NGRg/uQqe7W1l8WaXl2
	 F3T1UIFRZo3THz5czfqSJYdtjEVjRAooBIlBHC1mEdtdXBmqajrfdMj7SWIfc/pgyQ
	 AnnjljbSAwLrNWEgnVySe5hhkDhbCcuog4+DQMnwzwKDY2Xs1MY+4nIPLTme4rQfRx
	 KZaptXNbARJBoEm5uLbEZ35YIhiv5ZoYfIMHRagOtiTBB38lMAWqfx1eHTSemYi6O1
	 OoH7RXBowdSjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 37F3160617;
	Sun, 20 Dec 2026 20:27:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 69719EC9
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 20:27:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5BA6360613
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 20:27:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1cD3M28JhVCR for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 20:27:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 61DB360617
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=195.10.208.55
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.55;
 helo=mout-b-110.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=H8NPhdnr
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 61DB360617
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 20:27:03 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jstGW6CBgzNkVf;
 Sun, 20 Dec 2026 21:26:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797798419;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ZzRspzj4iwEpH29wj2oKAh61h+UOqOIwcNGDdq182wg=;
 b=H8NPhdnrV6FpwMGB1VWw6+XqDTUHm+XCifxK5By3M+j/vWjJ/BU5g7VG4MUsMKxvnh6O9O
 Ohd7FDor0D9SFGiFPFySd265b+4gEKk+tCo4M8rrZa/foBYStYDZuZNm5Ot9dqYweOtHyh
 MAqlBO+B5L8raZ/FchCTlG0c8Ve6riXUWWbWH+ml7uy/IV4M6KaZKRlaLKq0veLIX6tIQs
 //e6Rs+z8S0bOQzL0ISRvkmn1PzX0p/ftyZkCQ0DEoSCHWNKoldqC5YXcnK2iSOg55ygOS
 NPAXfl1DbBrx6umSNxsMCRwc4ARdlcb4jCixraP6T//DkQdHhqaxLXo+htsW1Q==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v10 4/5] igb: keep the stack's Rx queues that still
 have an XSK pool
Date: Sun, 20 Dec 2026 21:26:52 +0100
Message-ID: <20261220202653.114253-3-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-278095@kernel.org>
References: <20261217154909.2455384-1-antonio@mandelbit.com>
 <20261217154909.2455384-5-antonio@mandelbit.com>
 <sashiko-outbox-278095@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jstGW6CBgzNkVf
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

> Can igb_rtnl_resume_task() race with system resume on adapter->num_q_vectors,
> adapter->num_rx_queues, and adapter->num_tx_queues?

Same as on 3/5: fixed in v11 by cancelling the work item in
__igb_shutdown() for a system suspend or shutdown.

pw-bot: cr
