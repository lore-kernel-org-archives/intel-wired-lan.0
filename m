Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BEE606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 08:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=n7F3L0Az;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V83EqTtX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0DA9360671;
	Tue,  1 Dec 2026 08:28:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XnnBj_rest3i; Tue,  1 Dec 2026 08:28:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7BEF960809
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796113732;
	b=NRbf7eTMYNq+flnioQl2L6VMD3H90TOaaTxT8WH853cG0G2sm6i+9HEoGeJ66T9Sw+Qe
	 guDioPdBSL+wHGldaWFICrA5tuUcs4mLdaShjmbuwWvUesX1fGHmBAqYZb9mWp1Qy4qvE
	 pd6AyqHGQB4xfRH7bRNqxVwOhXUY9M+9qqjaRXSLRHRhXPO41PV0UoRQj5cyPNYOFpMxB
	 sAB5D1Cpk9lvWA8I2KWszYbv2swqYFm313URRAGmoeYAUydb+yPJqEskrSxu3zi3VvOaq
	 S3SqOujOh07yxSUpqw8vTjQIfgJ22UIZp1+i9fZG+q+DZqhF8p5FQbWjZoellz6IrCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796113732;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=Utkw5ee26DzFDVncwS+Fmx8QGMfwuyl9JOuZ453OWrLKmc19nB7TZ44IS11p4zPgvglO
	 eYDTudKLQYSddy1cAXrear0q4hqFAV7UXMFvWg4L6XtmEKX5ZK78ZObqq519T7rPr6i5B
	 9tdpRC4KNnR66tg0ievqNpFsrmydUejQPc63/tr79sfVN7j6MiqTW2UPNXBAUPhLWLRzw
	 ZGYyN+KwtBnyFMHKUPbUzPPuV26Eb0GvcBQXNCDjzrteZXp+v+tP/WWNhxPaYplWX9un7
	 wMeDkl+edXN5RV0We6Un0Z7XBQwpyJkxia9D0GRECKSEOXVSccgCvLPd0xU6Kqogsjg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796113732;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n7F3L0Az3FacfzJdzYmuAxRiooZaD49XIi87ouXBIC/io+5N9Iph/tsC9KZwuOjx0
	 GA+QbwnKfDqBMOtg9YogSShl892ClV1/OUZVfe0EuTdJ03O09pMup8GpJe7z3Nyh+o
	 IArOKmXI6JXHz8AgvtPEv3L+qd/pYMAK4ejAOggIpFvgGc1JWvJcpTkSKfb+UBvis4
	 3flN1OIFPqJ+cDqM5/bqc66IqOxm6Hos/QfnD6IHxTEdKyrtQA7DLBA0wCZmB8IFwZ
	 65+mxMMhw9IMnw0KSnM5OrmzK739K3dg8e2MTKFib98Y3uj5D+JWn1EQr4hwUO9GJ1
	 O38pD3G3k9w8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7BEF960809;
	Tue,  1 Dec 2026 08:28:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F61D373
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:28:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0C79F4063E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:28:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bnEzmwHtpgYk for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 08:28:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6ACE840604
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=V83EqTtX
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6ACE840604
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:28:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3EE4841130;
 Tue,  1 Dec 2026 08:28:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43FFC1F0092A;
 Tue,  1 Dec 2026 08:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796113728;
 bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=V83EqTtXFyE1ZMac1smq0y0FkYE8+hckuraZX9C4lVxTx7UUJyOMU9pgkY9bB1r/T
 nJZIxXHKWb8nmPhM3mgllldlkxD8Q8VFcnD5U0GjOrLZCx2OM96mknig8i2U/xYgeM
 rLGw8Mg0OwlX8hn8U8D1g9iCFgJE/141t14/NDPM243aQajdk6N7G1zbz94qRoPRIM
 33bEqnoEjpCZqIB6OEKg9eLgXyRRA2tTR+oMGbK7WKA0Rvw3upI11fFCsjKngpU5lt
 VLoitziigp15bmimY0VXYgjgM4elfzAPiB3yohwglRu0OjVxOQO+N0W93t+YotOMCM
 prbhOb3ZKKyYw==
From: netdev-bot+sinfo@kernel.org
To: lirongqing <lirongqing@baidu.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Dave Ertman <david.m.ertman@intel.com>,
 Daniel Machon <daniel.machon@microchip.com>, intel-wired-lan@lists.osuosl.org, 
 netdev@vger.kernel.org
Subject: Re: [PATCH net] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Date: Tue, 01 Dec 2026 08:28:47 +0000
Message-ID: <179611372777.3305.14460916534844535223@kernel.org>
In-Reply-To: <20261201082402.2986-1-lirongqing@baidu.com>
References: <20261201082402.2986-1-lirongqing@baidu.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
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
