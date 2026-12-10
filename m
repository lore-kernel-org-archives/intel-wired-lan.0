Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D25606A331
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 15:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=jkaMlR3k;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=dhkXv86t
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7B12E40C39;
	Thu, 10 Dec 2026 15:34:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5ZyfjC0ccFzT; Thu, 10 Dec 2026 15:34:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BB63640BC2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916854;
	b=NJiFr0S08Zwvl5vejfamurXMAMetyRypmAINY6X/TvuoF2LOX29Bj7LfMxbi/qF34Xgv
	 q9WXFskp6q1d2mGpcSzAscWadYRYd7rH8wIfz/9zKyOznPjx+zpYBgnItUMFq0Fj7JMyx
	 feRZyjxzsBQcz0FuOTLaffnQMdZccPJNclf6VDd8gS8RW0XEe9ofdz74IFSB28vIxc8wJ
	 QOv3wzrDM3xgogLtWJN0tJkGmjPNDOn3ED5Eb199PbLQ8B4LhGraUsu6c1qcM6c544tKR
	 RjdjE+3AEOT9SoZZljNrzVsQdE7b+fBwbI+6u9aQkTVJd9NxemXlAk+hspSC74a9sHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916854;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=aMS7CRcHOBn2i9WyEEgyeL6X7LVfZQIx+FzokffntGs=;
	b=JXNby8uwt/u3nzZFbvI7T2jN5t7wl11BbRN9MzUEJzUmkP0Mc6PhprOZDWvbI06TZJGf
	 V+Tsf6H9znpH6nKHsm7gQslTILRKAuLR5CKlo5YqypnkcycWCEuWb5pGhq3dKzPwp6TYU
	 Qx4db1sIw4Ny88ACMT2hlzpAo8xCPyODDYpKtrqdmXBTZ7sOLipst5WGbEK0YPB3On1+z
	 ysu63PKe5/8yLAvxX1fV3zLCe1U4WtmHBahyVIMBXByeFNWyhm9I+YgrfaIS5zbLmDlN7
	 D3HSxKkFxqn4VtCt1aQ2MJIxjAzV739NUY5EhBSbZXGoZpibZcyumv5NQo7ZSdlwjjQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796916854;
	bh=aMS7CRcHOBn2i9WyEEgyeL6X7LVfZQIx+FzokffntGs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jkaMlR3kdnFdvF/ADpTUBtsfWxk8Bb/r6N5xYR8EOgK1xFUYj6S3I7Ft1hXlnhx/D
	 W4Clrtr2maSb1crqgYW+PW6KS28SN4qI7S8VsLpOBHw03SHd1/hEB89A5Cy6RJvLks
	 NgP1KeDLEYebPF8G4UJgv7gxHTCz/8PREc78TfLdQHWqQZL1toh8DqJwNo1Nus4/NQ
	 vbKs8pWIAyiLYGQv2+tXuLXF4Lgmrx4BodgjPSSX/IhkfhAtSjPk42MwLNhek7Xwy9
	 zjLtXpuAjuuuJ144HGpexvlcAbMAcQb26jHHGXmbyeshKN2ZMt7OxOhKgG3a66WHLq
	 eZE/6iBIDLgrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BB63640BC2;
	Thu, 10 Dec 2026 15:34:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 123FA36A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EBDC881EFB
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GsQdeplBAUZ3 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 15:34:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C561A81EE7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::206"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::206; helo=mout-b-206.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=dhkXv86t
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org
 [IPv6:2001:67c:2050:102:465::206])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C561A81EE7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:10 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jlcFC1L35zNF;
 Thu, 10 Dec 2026 16:34:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796916847;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=aMS7CRcHOBn2i9WyEEgyeL6X7LVfZQIx+FzokffntGs=;
 b=dhkXv86t/UfgP1C4CqaemdlNwu1yGBg+cmg7LFsTWKIsgAKqa/EY1Ner7VFWQF0eGmwWeW
 HwZMITfoOsUiW6N/c0kl1OKX4Ktfw80TxJfgLLHUTEWvr5F652EcaetRbghAM/n7z660Vf
 cEGu5ZWoCq2wgXZ1RkaBKI9ErSXGottOWWZLQna03KE04/JvxDJeLxuj/npOBpqwcvuPTL
 Gqq76WNN/vK6BclhBWsZRi7lxrVphfQ5Vh3QczjhZATnO9E5LKFyREZfqeJkLnxskCSx49
 Ru3N/Rjuyq8dzhgErrrqBbKvfk1XAxu9pCk0vUn5WwApvg41AHsF+yC0bwZ78A==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v7 6/7] igb: resume the device before changing XDP or
 XSK settings
Date: Thu, 10 Dec 2026 16:33:53 +0100
Message-ID: <20261210153355.1911412-5-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-246832@kernel.org>
References: <20261202002317.3140591-1-antonio@mandelbit.com>
 <20261202002317.3140591-7-antonio@mandelbit.com>
 <sashiko-outbox-246832@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jlcFC1L35zNF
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

> Can removing an XDP program while the device is detached during PCI error
> recovery cause a vmalloc out-of-bounds write when igb_io_resume() runs?

Right, fixed in v8: igb_xdp_setup() only updates the software state after
a failed resume, and PCI error recovery is left as it was.
