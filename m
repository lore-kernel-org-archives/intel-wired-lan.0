Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80487606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 15:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ekNmdJBh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRlzsz0H
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5E072406E8;
	Mon,  7 Dec 2026 15:42:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZqT564SffTy9; Mon,  7 Dec 2026 15:42:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D1DAE406E3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796658174;
	b=YzgwrgVNd1CElTT68V83zUNGxhmIGtfySJHaK0FJv0y/sa1WCVdcPJqYJtPO/0w9Rvig
	 JNZTRHbOLOeKosq32RL0h1qq8Sf9NN48ZMao5xp/aR6eF7e9cmIRCYQdopnQweE5dtaZg
	 1/ymWtaIlEGVIwCC4yc4TLBvJc2qAeNt6hU8OI69XjP6SjJ785KXqWL39DZ9PFqRQ1dtA
	 nWE2vwRRgZ4DNBAmHpo6YNY7GCja9bJn7pgZhFF6SE+qiwTMA1iltT/oNae81tORkZYTD
	 m6V6zISioCGkgU+KnwTOoBmP6Ll3Kjdep0Yc7fgov9g9/yObyreYRlss+afGDP7JbBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796658174;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=Tzb1+oaEWYtgs+GE303gMGGyJpsPNUx/8884H1s/hbVmz4WBQXx99tkZ/1p2GqZcTesR
	 sCS1cfRqJ1meRupjKayggdY9U9hyhmI4DGABs0DY8pkmaSxlhYD6uIeMwpnzKCeyBXVrx
	 VzwBuuiWaYRpwrCMSLMpSx71+n7Ve86wdgLFG2NaZfiLekavfC7mJ7ryuBgqf+4Yz7Umj
	 gc6gNSd8QK3zqSMORsdOTC1zspGgMnXrZjNmKOSziYKXxau6PE/x71WueKrTDx3UhWwi4
	 EsITTASkSogmKK/fU2RtdQCx5aUSf60vVVOKdsaHCC5/5xMLZ2gt2KvgoUGO/9eS5oQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRlzsz0H;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796658174;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ekNmdJBhg1s7oABqgbHC/XJpkyk+1U5y2pRlUsFNEpjfbeaYu/Ve4cAaJggBfDPNZ
	 CRptlI3bKYiIJX/dIMrd/bM9t+uPHk7YikJ4NrkOqbF3fyN67kXu1OaM1JS5Lk6Qa3
	 3Z5m1JBpwD4hjDCNhi2PpM7/Qw5fkybG405ewYaQzLnBiGO+7EUM4h21iQUiwwSFr8
	 gmwvxNXL65VFLplU9eDkkGUa1nVJOglm8vhi4Qz8i+t3yIL6RRSzz+sNLTFHZuXyf1
	 eRuXvWiipKcBAgVKnDwezo/Y1pPurnK952Ssm34N3pnqV5QhVFEBUGe+eeCHq/3J1t
	 KWvie75na1iYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1DAE406E3;
	Mon,  7 Dec 2026 15:42:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A96912FF
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 15:42:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9E17E406E3
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 15:42:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FB4k2WqgfWRH for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 15:42:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E0A4140688
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=IRlzsz0H
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E0A4140688
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 15:42:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E3F77418A8;
 Mon,  7 Dec 2026 15:42:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 455651F00936;
 Mon,  7 Dec 2026 15:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796658171;
 bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=IRlzsz0HNVWCXEbJlMAQH8ljZC/D2YZ/qbwvOy6U0j/qhXx6C7RAIRbNhu6GEgpb9
 Bcl+3ETrgRLCIz5uHLQa/LtqDO6r9+XFJ8lEsNDg+bitB8XRpRQzTnK+g2KSmU+JlN
 k4P31FjZDGfWNRzuglqG9pUe+1oGyFh5KYCNxD+9YZx729+kxvdsyv7k2td/RSQOLH
 //ALmpzdIdcg2prsapWG132TGw5cjMq2C0L9wr+8fGkvMw8H2KmEQvcA5SFqVlFthS
 W6HOE5bi6Y8c76BR8HaIoPQ+lEq8v2h8x6+XoQ+8yTUu66IwC2r1FOfKRYiuKRqyfB
 sTZH21Xo98XFw==
From: netdev-bot+sinfo@kernel.org
To: Alex Guo <alexguo1023@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-net] ice: map 200G PHY types to a media type
Date: Mon, 07 Dec 2026 15:42:50 +0000
Message-ID: <179665817086.3307.11705886694527164035@kernel.org>
In-Reply-To: <179665804477.1184304.5098156870738807181@gmail.com>
References: <179665804477.1184304.5098156870738807181@gmail.com>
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
