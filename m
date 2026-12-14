Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DC2606A327
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 13:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=fvKxQ3ao;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k98eIzEm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2CEF640711;
	Mon, 14 Dec 2026 13:32:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZKUybuClZWEz; Mon, 14 Dec 2026 13:32:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B6F6406F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797255128;
	b=CtCfg1DnTsNr6vhmnONAor62p4XrGGJJu1+G0UBCS6veFUeTzPlKTiyYTQHyA+nc0w7E
	 24HhtdvXwiQvec72Z0HejAY6a6zYQvNUZUEdQ/UwNid3YCAB3vu23tSgWADJd+LrN14IE
	 furhw1RGrUr/aRA1KfviKVQiZi+Nh12KT6wqTu+gNqGMDCKYkonekIyAAPoOp1DCYNp+P
	 2w5lgC38zCXSu0MkAik9P7IwdgvWlo+FlpF52UEEwPBEAJgAjZMwMYNhaLKyLVyoFpdT3
	 yL6/T56mh+QT6h5Kf+kFLBhXf0RvskVTglRRp/+WVrIIs2nll3ci+cAD5o0FEyNb/gw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797255128;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=rWmkwcqhYd24nv6/P6kPsTOJuX+PJpcEgo31Z4sI3fk93/j438Wec3h1+jpVTMhcz3iU
	 XB28EghE0M28cZNnwUxDupKzwld+4QSVf+Y7wx9WqEnsLKihUCVQzFzfYFhtnAYI5zR9k
	 +BVWLWtH/dyxnFhkPdXyp7NyhMRRMXRAp+uoCl/eiDaDhfydeKQYVc+mRMHpWf+iq2Euf
	 b1+TEMzmXtV3zI/ti77AuHoQJlqqnSiLafXqA6iHlpd+uA26oKi8chTEXD5QTgKMsFzZF
	 o3Ox86QNLz1AizN3P4ccxKlMexWb6RYVO3rROGvyrEXsZCe0FI+fiMmz6/VpoQzX9BA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797255128;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fvKxQ3aoJmNGG2aEKJF3kjPdPFqG++XiAQi4mqm5b9CHIsH1FSi2j8gk99yZBFIBU
	 Ev5jtqPfCkv2Q5p1kfOSzImw5nc3/yyDQAF79KVy2Sx0C6IpfSSPWk4TT+tw7RY5l3
	 WYfE0Lvo5P48jBKXhtGc3r8m8ERDxmI5C4L8QRM5zig9gPBkkozWCLxmcsMkQ0zcoE
	 PFsv4/7WBbhf+sn+VUaemPnvkVcu4V6I5SakF3rmQ3bYnBeXFqgmCB7aF+d9FsuCTj
	 vElDwlKr/YcYngQfwJQCqMmZ0cRQqMyRkBzgG0Jsc0q3jXZTE5ye5amUTJ5vjfNPjI
	 0GrEIhc/3dfPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8B6F6406F5;
	Mon, 14 Dec 2026 13:32:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 835684AB
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 13:32:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7565E80E09
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 13:32:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y-bn_VyZTkz0 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 13:32:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B9DD780DA5
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sinfo@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=k98eIzEm
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B9DD780DA5
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 13:32:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3FEC362160;
 Mon, 14 Dec 2026 13:32:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59BC51F01564;
 Mon, 14 Dec 2026 13:32:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797255124;
 bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=k98eIzEmuRJkwpHjZ7AyOTlVnjYAlXSuQB9LsKdfqyoVCX4iiMbNCQdtN24NxcjsD
 4ke+2wF/W7G1xRLow0k9en9VlmImBhl+2GN6b3k4kaqWJtIlG9jtfyO4pMntM4e1Js
 dUkWihh6U+hfYEcBJaJJFwZBsLRy8e/N0NJRGqILXUECk4NaZrBqbbiJXc21oCcTbD
 np2SvTHioQSy8l6cHyuSbIRRE5x2Vrr8JV3hwbFHDVmtTpyXObg8s7utXaAKWVV8Vj
 z6PISg3Phf+0FXBlf03vqtdeZ0USwYhVaJ7s9H3aI2JFXeD2zX3vt8aZVrRfQdBIzU
 3ArlvioOhSX9g==
From: netdev-bot+sinfo@kernel.org
To: Ziheng Wei <zihengw03@163.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] e1000e: clear buffer_info on ring setup failure and
 guard ring free
Date: Mon, 14 Dec 2026 13:32:02 +0000
Message-ID: <179725512287.3294.656355044144112895@kernel.org>
In-Reply-To: <20261214132621.227871-1-zihengw03@163.com>
References: <20261214132621.227871-1-zihengw03@163.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
