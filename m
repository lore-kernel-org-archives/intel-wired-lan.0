Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686FA606A32F
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 19:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=vv5mLeHq;
	dkim=pass (2048-bit key, unprotected) header.d=steffen.cc header.i=@steffen.cc header.a=rsa-sha256 header.s=MBO0001 header.b=XibVxa8x
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3B6D240632;
	Sun, 20 Dec 2026 19:06:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jPQpADUeEy4r; Sun, 20 Dec 2026 19:06:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8244C40635
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797793569;
	b=D+aErzLW3QOR7lE5rsPGydgVXoxuF+nU7bynOL2svjzOHB8tSpFAQZMZNJgWhwWAq6nk
	 V2U8mPppziwt7Vlud89HCZwS3XIQt0sMNeYrnyF4qcBOU0H1MoCp/VGn0M0pBF6gYkflj
	 U5JKGBgkPlP5vbnWBESsvenlKhXWgpiWfFePRx+AWGzGpgbDi8DRxq0Md1yPjEmTBS8nC
	 PulLRBv3eaFxk+DrMgOfAOfRRYjV+JoewuST4ri28So448lGNitAlNxWXXeRPYxt2yVVo
	 T5y25Jh2s3EIrccNF6v9+XPl/Uj/5YqVCy501r3lEyiAeAZmRPd/vgdHW3yU5PoU/nw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797793569;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xLCibPUQ0ykvdt+BmS5anTk8gwf6NGgzKxjORunJXPE=;
	b=TX4Zz9EX/zYkwZagxOQcspJ85Y1do9HuKqw/9rx5+EmvNpe26nkUk3WCg823+PzPseo4
	 onfMiafWPVEjRZahg1wIArRAjH0nfhiz6ip9XBr9EznZFD9RkFOkEkaPyx8twS5416Rpm
	 yC+wKNSDzkK3OafaT2pwOVNGCNG2DMHp65vla09P48NTxbBEl/QjTm/2CYq81jfdgdaEm
	 gqgxjrJgbaQeYwil0ICne33E0wwH5MWz0YNAZZl5BvKP/O6Ne/Xqv1867KpOkL0RNOI1z
	 yn1m9ZAbMDtR9pwhmAjP2SBLPQV/pLX/twuV1mV17ojgQE02Y2YQ/n6H7R+jUKO+Aug==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797793569;
	bh=xLCibPUQ0ykvdt+BmS5anTk8gwf6NGgzKxjORunJXPE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vv5mLeHqEDkWkE90pgTfa4semdFNlw6eqG6T84BbGXgfX9nA6C/vdJ00NuaNV5XE4
	 LhQq0GVzFCARrSZKgaUC+5kt4ncD8qHJ7l6qY1hYuCFKCXY0EoesC/oKWeWozvkGhm
	 ZF7Fm1fjRH2p9SrE2JiiVRAw51AxtI6vBSl87dJPBcV994bzSgn43OEwT7dBoAqFtp
	 yUoXKc6stpibQvTueywXBb/pFFVucJIkjLnQReNHDJik+QTcWaTWuKwEIL1k3EbIbO
	 Vz7/Tjn/gLHFQDlMp3AefPWCKHJ1IZv20eoi0RVBXx+bSfHLlLK2Dznfyvvkf3BtXP
	 dWY7+6d92542w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8244C40635;
	Sun, 20 Dec 2026 19:06:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 28F7425C
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 19:06:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1A4DA80D3D
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 19:06:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SCqLbX3DY19d for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 19:06:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E699180D3C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=80.241.56.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.151;
 helo=mout-p-101.mailbox.org; envelope-from=lists@steffen.cc;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=steffen.cc
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=steffen.cc header.i=@steffen.cc header.a=rsa-sha256
 header.s=MBO0001 header.b=XibVxa8x
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E699180D3C
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 19:06:06 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jsrT70VRJz8vk4;
 Sun, 20 Dec 2026 20:06:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=steffen.cc; s=MBO0001; 
 t=1797793563;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=xLCibPUQ0ykvdt+BmS5anTk8gwf6NGgzKxjORunJXPE=;
 b=XibVxa8xdwdy7P+KlyQZdnmFfbmF+Bv7SSHX+MsrSVymN5O9WOjdw1HMwnOpZbS2blVL9O
 KH/N9VBklvJhFniKgGVHssGXT4lxeDgx+Z7aWqoYe20yvmAdBz4xh+UOtLBHcsp1yIcdu/
 cz/AMV4r1MXHM2K69k/d5VGTT3EDu3znZQjR2WxVh1Pl8+88ElP2vW51RAAWRve/dGDhzn
 2OObCXwTGmyidbVAaeHA3+fAeYSDXMdJnMMPPQJaZlZDh8/d/X6daoK9NLhJHp/b4f7VWv
 FCGTMnA9FFE49RHJE7s71LvrrlWj7/DXuzmVbR76s+ZZdGOTu8CISgOUx6wMgA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of lists@steffen.cc designates
 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=lists@steffen.cc
Message-ID: <d2a044bd9f47e503ff3073c40af9338931171c75.camel@dirkwinkel.cc>
Subject: Re: [PATCH iwl-net 0/5] intel: fix a Tx hang at boot on I219 and Tx
 hang recovery
From: Steffen Dirkwinkel <lists@steffen.cc>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel	
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>, David Ertman
 <david.m.ertman@intel.com>, Toke =?ISO-8859-1?Q?H=F8iland-J=F8rgensen?=	
 <toke@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Curtis McBurney <cmcburney@telcobridges.com>, 
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Helge Deller <deller@kernel.org>, Kurt
 Kanzenbach	 <kurt@linutronix.de>, Steffen Dirkwinkel
 <s.dirkwinkel@beckhoff.com>, 	stable@vger.kernel.org
Date: Sun, 20 Dec 2026 20:05:30 +0100
In-Reply-To: <20261123-e1000e-tx-hang-v1-0-ecb4309942f1@beckhoff.com>
References: <20261123-e1000e-tx-hang-v1-0-ecb4309942f1@beckhoff.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4jsrT70VRJz8vk4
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-11-23 at 10:55 +0100, Steffen Dirkwinkel wrote:
> Patch 2 fixes why such a hang, or any other e1000e Tx hang, never
> recovers: since v6.12 every hang report refreshes trans_start, so
> dev_watchdog() never calls ndo_tx_timeout.
>
> Patches 3 to 5 make the same change in igb, igc and e1000, which stop
> the queue on every hang report too.

Curtis fixed this in the core in the meantime, with commit 593142f8baa5
("net: keep txq->trans_start on repeated netif_tx_stop_queue()")
So please ignore patches 2 to 5.

Patch 1 (I219 ignoring the global reset) is still relevant.
