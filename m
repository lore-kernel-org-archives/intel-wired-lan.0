Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7AF606A31F
	for <intel-wired-lan@archiver.kernel.org>; Thu, 31 Dec 2026 09:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=NKVc4Smm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLl6iE6H
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 062C740612;
	Thu, 31 Dec 2026 09:36:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nwg9c9FL8Pxx; Thu, 31 Dec 2026 09:36:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 51E0B405E2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798709781;
	b=IaX5wjIifMkt/LDeIwt14BY6MOWxM6MH85wgWBStEN6ynnK1G3hrKlBToKu4QGf2fr8Y
	 XJDr1G+DGzShJcX+cMen2iNHvX1ZFofc1xwyPJtrb8rWD7DTclcU4AD8Auecz5jrrsLle
	 Pi0NvOE284IMlDkOhBeAWqxGB50LuJ53ZoH8lvhWLmCrxcXnTgp3OXMtP6hwIPnFBqxP4
	 kilf/1i2GwsRJQZoAFh/ZWO0GbJgpHUFYXRo+WdU11ugMAjfw+CqmBkow+kwMWULyyKl2
	 yzMJs/QOupG6rmasS5oTp8eBy+Rco3Xa02UggWCEW0midOpsWL3mlVvlUJN0yCzllyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798709781;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=ijfDOqCkSUS45vVm7iuhYn5RU437M6jpxy6b02oI/BxGBMtdMm8BvsXgzi7OUzmqCJv0
	 vGVC2Hs/goCFjepXn6pfZ41vuyZc2FJznF8fw3uj2rkz7apAlqYUccFqhNyQVLTpTeM+F
	 AAYFeSGdwJoNJLEca9xInAkjWvxHk86445xFb+6T5knTZnv9L2+hrjw3bkysdoqjnaL72
	 7Qa+IE3M2Cm2Myocf6DkoFKvP7NaBV3inElF+Ty2Pn2Z2DMtRjPn5Aa0b8KZqpA6N7xO3
	 rV6I4JIsWqWYKdigpCfzMeYMBYQNq0XjFTCzZfxO75fzQMbyvqzd5OfGDi2eSVQjLIQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798709781;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NKVc4SmmAbN1TbuEp0K+Tge0a+5vLI2Dgjx4Y26JrOntAea6a6PmwiJEEUr6yGcMd
	 +jyvnrfmzGETEPGPDF4KxuI2a+7gbzj0d24Xkbr0PDMUKiSSvwNH9zFMOWmvOkG9Hv
	 ji+o2r/KuO9yrs7syBi8EP/Vg+Ex8JXl7F9/1X2zXkRR5y7zYkm6TA5mOLNbXFIf38
	 U7/cLtiVheCKVyrl8RVxg6ocqIMxqlMf2oMqAqWScGGWnYIvR5pHMrb29RnQQQYZAo
	 QuCdKTv9/XYSCtjOORSLzxhrVLvasVipHFW7ZrJrrdvo64ChgWjAg9jNgK9J7e/1E2
	 C2oWHMa4pTfiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 51E0B405E2;
	Thu, 31 Dec 2026 09:36:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 90D323D9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:36:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8E18680A91
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:36:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dufv18yf3eIO for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 09:36:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 10F1180A7B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=CLl6iE6H
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 10F1180A7B
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:36:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 52EFA44485;
 Thu, 31 Dec 2026 09:36:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E40C1F000DB;
 Thu, 31 Dec 2026 09:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798709779;
 bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=CLl6iE6HYMNCw4S/nSt2bNUsdc1iHdhpjlwD8iB4rlRgvkdTo1bCaoDPwmfq6LksW
 8e2vCX6AxiAvmmX48+RdfM+zkcfF9+2CYBOPaEB+lwX+NPrBbX33rfY5RpP+6T41Pa
 IjChKnk5YMEX9zzKVkuLDBnbsu/CCYBhYSoPYKcb0ceJ2moKYsE8c/u+Ut98VrcVoR
 i0gw6OYpUul2EuQ3wS7P4AdUlVwBuMfdnx7WA4ZwhW5SdyZE/sjd+ynCWABRpTzF7b
 3bFxu3lhfPCS9AjaQellxvjMnaU5+WVk/igqmpiQVJmUvSvcs1PWNiAYBz5G0CXi0d
 qe6FoeuRw/hxQ==
From: netdev-bot+sinfo@kernel.org
To: Dan Carpenter <dan@pereq.eu>
Cc: Joshua Hay <joshua.a.hay@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Emil Tantilov <emil.s.tantilov@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
 Madhu Chittim <madhu.chittim@intel.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] idpf: fix NULL dereference in
 idpf_idc_vdev_mtu_event()
Date: Thu, 31 Dec 2026 09:36:17 +0000
Message-ID: <179870977783.3287.15945988212033518109@kernel.org>
In-Reply-To: <azYhcfY6DUqgFQ3l@stanley.mountain>
References: <azYhcfY6DUqgFQ3l@stanley.mountain>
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
