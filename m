Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557A8606A323
	for <intel-wired-lan@archiver.kernel.org>; Fri, 25 Dec 2026 11:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0wuPZhAY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/0GeYNN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 35AA080C98;
	Fri, 25 Dec 2026 11:10:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kgd6ZT8uouOa; Fri, 25 Dec 2026 11:10:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0DA0480C36
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798197012;
	b=JBwAMNG9E/uuD8KAFppQUVLSkR7hrhadFqrwYNNXp+qjQYmBI0dChsfQl/jIDo3Vz/2c
	 0kNRTPeul0j1Mfn11Py21WrpL/05/3FmZyUaIuinA30aBaJ3niSp358ioJMg2m7GxXTZN
	 gt9Pqg91vIASQpgfc/PERi+axD/CSCjAa6cqq4BB9Rw4LvP3HmdzFYF3mg2ssPwMSHA+y
	 zD4GHiqp+/OAnCkzWRIIG9fkoo4yDVs79OiumX2zLazJd2mTxzCWJ1GVSRvEC2wDtpKFN
	 nf7gFBxLNZ/FcYG1tsjopa6Kovu201n2+bcH1+ITMYN47GeHeVQosSCXdWCPnHYhk0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798197012;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=TJqwTjcphS/J5sib4DwRBNqV2CGGl6TYj2Fg6MgK2ZmZsR+WYthvopj/j8xo5i8j16AX
	 DjaY2oXgpGnaFUF1TMkgk5mmlp6l9gofOjB+nRP7Hmqeln9GtgJ35G6EsEGLWM8IiL1Zy
	 uI3ydLrtrGhsPYsWoV1VlfjTjXo4cLGLnC4fdvISmV9S7tDDQiW+dL4OZ/zaVTHmGbe/R
	 VgFoHGOQw5iX+OTT3JbWa+YD5sCd3rIrg8vjOUAe0SLwA0LjEa3ZGfeFJtYU5bPZtevSk
	 YIJqMB9IbKgipyzmDhRdi9f0mSTviKWCPENV/CYMR2dvHIhcQ2ynVoCUI4nI4gq4KKA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798197012;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0wuPZhAYsRFctwXyGgny1inRk3UYsZiGdeVOvS4JGLHBJwbXSTEYoH4UUUgTq8JMi
	 P1q4jwRnI6B9KLs/pkcP5jqb/H0X1a9Yy/QDbHZGbRNsm17OXOOEznYV7kuPNzfNpz
	 YF+ihap0hkRlGz5Ez798SDHkKUpBwwLG+3DmSso3sJwyVteE8LPzL5qau8do35pDQd
	 RtKEODyaSro4qoBvTGFQ+uEduLdDD4f77O54p6FBw4V8ZkOypjBuQA+2+o5HMIMY/p
	 MLQI35k2jpxM14mCUmDAih5Ar5JZHn+H6V+ork//D3h3uYIImR+Yb6joVL4C6O52+r
	 8FEh6eO0hZbxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0DA0480C36;
	Fri, 25 Dec 2026 11:10:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D1AC275
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 11:10:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B877F605D6
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 11:10:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hk_XfmKoiOOn for <intel-wired-lan@lists.osuosl.org>;
 Fri, 25 Dec 2026 11:10:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0AA886064A
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sinfo@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=O/0GeYNN
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0AA886064A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 11:10:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7C28C402AA;
 Fri, 25 Dec 2026 11:10:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5E491F000DA;
 Fri, 25 Dec 2026 11:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798197009;
 bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=O/0GeYNN+hWgJ69MByuajV6GhahMUBMfNJeQiS7eHOA0E3psxRAFnAvteqyBGiX+Y
 GfH2NeLLQcpiqT/IaVaUuUY3tRhSGJBBxoww5TVDeCXYHQVVqLsDJlbbLNqJkQzuWi
 eIMJYCklvF7+Yu/OSynoTnESX1cAOGt2cxrIyYhS5LQPJXEMjs9DA6K3LWcNaqQRmh
 r3GXyaUSc0UGqSwGz7J4omnXtfMUjZ1WH3ffbnw2Zh03WpBzf+4ADaXuuRgkStcB+u
 HDVoIHA4ky9L87+4TAJnaS+98oohClsxD6F83yXfLyFXK+cdLA6dTESaW2jE5H5PnQ
 E10pUTN8MXUIw==
From: netdev-bot+sinfo@kernel.org
To: Shawn Shao <shawnq1@163.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] i40e: map RDMA vector zero to its head register
Date: Fri, 25 Dec 2026 11:10:08 +0000
Message-ID: <179819700816.3287.7345435598390798969@kernel.org>
In-Reply-To: <20261225110719.158631-1-shawnq1@163.com>
References: <20261225110719.158631-1-shawnq1@163.com>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
