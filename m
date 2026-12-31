Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEE4606A31F
	for <intel-wired-lan@archiver.kernel.org>; Thu, 31 Dec 2026 09:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=llkgTP2R;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSAnPBFE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 47B96405D7;
	Thu, 31 Dec 2026 09:30:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j-JLjP-INlGP; Thu, 31 Dec 2026 09:30:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B9665405E2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798709420;
	b=C2EUyeCFXb2L0ye0RSuPVpD3O7p1jZA6lNnFkeKwWs/aqGJyKjO5rQCmt2hupBHVkmKz
	 3iLHpqz+W1mMM4T6KK21KmgUoS/Q2rVdXYwrfp6sjTDOHGZ2t5i//rvoHdJ1wwK7CaGJM
	 mEgxlbZwWmp6PiQeKptzY8LWXC/T2u1qzmx9jKdYgSFJtTJaiPurvaA0FIT9zEAOpvy5J
	 D3rRRgomHHP7ylThizLpoAiXQRA54IC/7RAoJZ8DxMYuIJtKIuytBVTKEZTaN2Y+T91us
	 M764KtlQjkHUEm3WMGBnbTg/a2k3KrrCYzDUXgLLWs5D3jqFOsXHwOBl0Ppg7g/NfZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798709420;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=SiaQHRpkSlqqtmuKEY+ohuNbrZnmBuxuXyfZBlnDzbHq8MJhtYo5iyiO9MtxNMJV3cRK
	 iWUjOq3KrxAJn2Hzp+PDrkm0c8hw4TxmtmcJkmSwyATzLE67ghvgo0LD+VA2K8wzK3Y2I
	 dF8k3nOPGAKQGaWnRhOVZuyTcbZY7lkZicJWnRpwF9lS/zuX2l0aazS6umR6JiAt1w57C
	 82zxjzKgyaBka8809e1u/uyiQ3o387EoR9+Xgbp2GkdEe1Gjn6SksgXgh4BfOzwkzyPPy
	 ptrROLZVky8VSV/KbwJankEYnSiUhVj4pJPTrYeJtOUbRj0iVQSZg+CWhRT3SZxtSJA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSAnPBFE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798709420;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=llkgTP2RgzgoW8mn2Q3RJTkSbFa6SkHj+PvD7kXupvoAgaqjSQ6H129kQNb+VFXfW
	 +zHyBWlGt/DSYErlRmBqAMQfOyW73xFMzcvctqWa8VdfuTFFRtHEDxUlabJZSLp/YZ
	 Qid031MGEUgNZvKwawiEvGvb2imh7b7ifEI1nUDff8QXJwb4WBTLVC2SMeiR8Tljb2
	 g1NJl/RZiKev3gUJxv+df3Vz2yDNbioiHUxOkPmDsv6o5r+eXDb+oYl8+7JMXgBkLE
	 5WaGychkW99Qk6PtAN+9B1Rxxn3W27ViyGmmLcnIdhidBrLEqjT7Q06QVkV4c4F5kD
	 UVbOla1BeBt6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B9665405E2;
	Thu, 31 Dec 2026 09:30:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 25C3E3F3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:30:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 16141405E6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:30:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i_PzjwmceQ0i for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 09:30:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 79425405D7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=SSAnPBFE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 79425405D7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:30:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8C4AD41834;
 Thu, 31 Dec 2026 09:30:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD6271F000DA;
 Thu, 31 Dec 2026 09:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798709417;
 bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=SSAnPBFER2Z4tanY/91scVKrw8R9ojM3I77rQ/ymRAGzZpx64nFpa1DWjtg5jKeaC
 5mgZZuO+PmcLRXwXjNlcyzMP0Ob2GUmUOz/7IdA6MO4C8K8MTSmsZjVYQtDd/OpL7Q
 2aMMxLd6VBPsx5EQdvzM36INzDTxiq1QQcQRa6w6gJKhxXfjM7cNl3ZXClOuT9PPp+
 /TBWsEtve0whm+H6BU0BKvtDSNK2nvk5O62rNCcsDMyS0+Kez6hSsd6NCkltUHg5Hv
 DNHTPvjPSzakPsuMtirUZI49VQAFsPdLhZ5+MREupW8h4EMEMMbm5PlCSg7pbMVUBf
 pdi5MIJT9WFmw==
From: netdev-bot+sinfo@kernel.org
To: Shirong Zhao <shxzhaosr@163.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] i40e: validate DDP profile layout and section bounds
Date: Thu, 31 Dec 2026 09:30:16 +0000
Message-ID: <179870941627.3287.17678814704015524673@kernel.org>
In-Reply-To: <179870920765.26450.771106125160111900@163.com>
References: <179870920765.26450.771106125160111900@163.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
