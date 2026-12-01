Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A458606A327
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 08:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=RnvFym9z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAJFdlbg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DF43A407C7;
	Tue,  1 Dec 2026 08:09:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UoXdJmMFOvq7; Tue,  1 Dec 2026 08:09:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A82EF407C5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796112543;
	b=d1u05qiHjCcUVyfHS9ttlENHEEzvLlKGtqwhAzjEsyYEPkWl3AbXi3K3Ei8dyaH2NWih
	 dcjNP4OVdxIoJc88NA/vtk6k5LTP2v2ZwioySUvW+9MyONBs3nAUeZxlcX3blUlyJ+nYa
	 qq15YHmrd8+iwguL1yaiv7NdQuP5jQZvpvFrkG9bvRfABHqKmT16kKkLQr7SBlGtLdYW0
	 tjjnJQw9YhngOBLi45SRT98kNX7xpiDzvPWAFPQexmsKGyKXSmPNi5RhfkMwM9aAT88kk
	 sdS550BIKID8bmeLWE0EdGIUYpcA/LGjsos1cNQH27bigWmFBTO0XxRtzpciaPi9aKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796112543;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=ak5BBv9QOf7HOdTBhgg/hA1bDUpd1Ljkj2R43roDRrJHwrGxB0OmdHofavWm59XGHgfl
	 QDQv18dOHmSOP2OLnp9sZJhLhWzMb59X6ImO41lQG+gA4mUNTjhurs8t1GGmACT4s0td5
	 qTkjFGqdnTw8MaVXH4wpWwcaj7wOsF6OCxwzu7lh8kgF1ZPVXamU2MWNgqxgt6q/RWkXw
	 Xfnq+TwZjXEYBarFbBdBqcHsaca1CbG48weSbgrjihad1oo175k790GEY3xKAUR6xuOzy
	 Gk3hxKNZdXovw+qmUGlieR5tBhfVN/aXSgCyQGxTVU3biO7tl/SC1DwPMjQce6e1W6Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796112543;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RnvFym9zuXOGUPuAlLilczT/f2FKMT3Z2XzvPRhxxKZvNzVtyL0IxeNJmzPdtEeVR
	 F+drAAV2dqDu6GuxyXPx+5neFwhVSNft6y3t3u9SAbLwZDFHpG4k3N1jZv1324UkGZ
	 1+21UBs8LOrNI/tFEqmOLySgcVaje2KxelP/pTnk6dJMqDk+cc+7npEgQIfZDzFOMq
	 kNEVhmrafHMGixH1TVuwS1DaDBJP1kZkGEdExw5Dd8CYjmNBiiRhVVqXwJl2lrMNy1
	 sKzJDpRYMKc9RxXC7Jk4I+tB4Ee/Ff4nZSuFUCeqOSNqd08L34H4QXAQO/hPjDAV2R
	 dBgr2gNK/fy3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A82EF407C5;
	Tue,  1 Dec 2026 08:09:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8AC27158
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:09:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 707C840087
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:09:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g4F58Lvo_uaH for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 08:09:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 026A340024
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=SAJFdlbg
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 026A340024
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:09:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 15F12618D0;
 Tue,  1 Dec 2026 08:08:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F0241F00897;
 Tue,  1 Dec 2026 08:08:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796112538;
 bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=SAJFdlbgrbg+/E7J+hMG/IbRkxhml9r0yEr7TG9gBeGjSDlITRyeBQToCRO56W9Ut
 zL3ekj9QgJRmvdTWw5yDEOd8PQ+xWLufVBwJ2S89s7nXOp2BkMaPOnqUnEG68v9MiN
 VvD2UvBSAaO6yFk7UHrTqC0EmniLyPZrSrnilnxTWJXdNdJUPW9w1/mc4fiOYsr+J4
 rl/vmw3ctEdXn+vIPcPDXcxUJgeR0Iqlwbf/dLnQt6DjQMBjQhj6h1cuLeGqXQPoWv
 1qR2WFGbDoJnOAp93ixW+fmD7SfBT3BcoaE5WuHHBQv3U7glnhVeP4TjskstqXUJ+t
 r/vxUgIhUuwIA==
From: netdev-bot+sinfo@kernel.org
To: Maciek Machnikowski <maciej.machnikowski@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, maciek@machnikowski.net,
 netdev@vger.kernel.org, Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: Re: [PATCH iwl-net] ice: fix slow signal rise on SDPs
Date: Tue, 01 Dec 2026 08:08:57 +0000
Message-ID: <179611253794.3305.2209520576387952618@kernel.org>
In-Reply-To: <20261201080620.149128-1-maciej.machnikowski@intel.com>
References: <20261201080620.149128-1-maciej.machnikowski@intel.com>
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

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
