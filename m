Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A38606A334
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 14:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=eBviq0pb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTDh2Wne
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 83B454054B;
	Wed,  9 Dec 2026 14:07:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DV2mGPaxrZ2J; Wed,  9 Dec 2026 14:07:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E3E4E4054D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796825259;
	b=qp2FTvFyYsnxAJxU6jx40ULIXnPV/TGK+5FX10A8naHaZB95ntyYE+UqItmAWOdO5qt8
	 hrd2VTtvzLHCzzBQzd1LsNSRavJAatOkV3VH89En+wVI37jfalqUNNBuUEqb/1gryu7pW
	 3NuF67X/gBTGR0MAkL4zNHNhDIomPQBXNlYL3GrmglYVhvc5usLI7Yea+zxCKUVHqNfQr
	 sTHTkeIS2bvZ9Yj1O9CHSqNDpusqPTe1c8yT+YQmKXl4+wE11iuosB7+d8/zxjcb1dKcG
	 W/coYEkiSlKVwj7gp5AIADP4lSjfOe/roi2KxolDeCexdFNqMbyggdeOnuM405Vsb4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796825259;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=fc10kq3mhMy1aP/zBiVRNxK0gvA5Hm4qrOHTXmso3WnQUho6INteEBgBody9b8xtQf2+
	 5U+p8FOFO/hhVfDus5XeaV+3WKR4PTVc3A+JqSXuchmDU4BQRJH2CKDQAz2xf1xO1iatQ
	 FcYp8lP7+zs2vcXlCrkGWmQYZBL3AaPuvHsrIMnuF3X6hP/HOFfhjRM0MDpYQd8f7nhoE
	 0V3nltKAr72Lv9GrbHm1C+8QnV2EXZoHVxKUCnpqhn1ufZ5URFG7mGQD4VCuNC7d/Gu5o
	 mgJ0U+O35unfrU1SLc6VifJH4wm2rclrXtmclh4AfVJsXRxfHBKHr5gtNn71B5WTBWw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796825258;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eBviq0pbnAFBQmECQQ/g05vPJjFjbY3AAjCFHkOh1VeLyHgCwEtHueqq5dHbmzSQz
	 9tjHY97Jlb3MZ7aygqUzMBGrmtb9qmo+2gHa3Dnr7tbna9aXR5LVa8lzE9BbrQ+/uR
	 bmen+yx4lNmby5U/15J0tYbyBB/QhMfaTgRG1LBuCaRqdF9ViPdbWAIQ4DIwYqSNxN
	 tJii1i1JdsJ18uSqQ7L6kagwnr7z92RWJ4qxNiFtirTHss2BpdjtSsFtaoR7ZeUdEs
	 r1qUdCE5iVx5TV6dDE5ISvojCWVraXnmEOnGZC6YKV33A1fysQegI/AJIWi8OFQ5Tb
	 1NGUuzn/r1kxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E3E4E4054D;
	Wed,  9 Dec 2026 14:07:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BFF612BD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:07:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A5CDA40103
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:07:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iCcD06fJsbdo for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 14:07:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 09F4840076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ZTDh2Wne
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 09F4840076
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:07:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9DB964533F;
 Wed,  9 Dec 2026 14:07:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C68BD1F00A1C;
 Wed,  9 Dec 2026 14:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796825254;
 bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=ZTDh2Wne2s1WMup/19DjW9aXo84GxtXFFrr6POWemyOIw3VwxA983HFPTkYve/gZK
 D9JmOJF4P8CwRavC3O0IvzW0hsLyOx83vYC17pmlq34UYYZTLcXZICIhm20ylguVqd
 4GSfS5wuR8z/+IWxyE0Jj+wxuSILT3GPNS0EAws+VhAz6+rYlSzQ4VSprJrhydv6k3
 gvSmDdk/1xkB0AyVMx2bEzs2oh4ve2+DPGg/42/983p9UNxln73qkgz7xKi0T5o3Fu
 hsjU8Vnh5K885PePnDao331Ff+BpoBV5XHaj6tudtXSQ6pHGYQB2fVdiyWebssL+/k
 sTjha4T99F+Pw==
From: netdev-bot+sinfo@kernel.org
To: Alex Guo <alexguo1023@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Jesse Brandeburg <jbrandeb@kernel.org>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-net] i40e: report media type BASET for
 1000BASE_T_OPTICAL PHYs
Date: Wed, 09 Dec 2026 14:07:33 +0000
Message-ID: <179682525332.3307.7838914655527127855@kernel.org>
In-Reply-To: <179682504540.1751088.2207882516178221625@gmail.com>
References: <179682504540.1751088.2207882516178221625@gmail.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
