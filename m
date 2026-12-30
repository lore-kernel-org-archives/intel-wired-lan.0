Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C0A606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 00:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=n06pAkqA;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=TIhd1NLB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 252C560680;
	Wed, 30 Dec 2026 00:08:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PVg-Bq2YAeQ8; Wed, 30 Dec 2026 00:08:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 70BB6605CE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798589324;
	b=WphWWY26xk75BnqWHHsLHWbX2bnOHf0T2RznBC5DA1OF/9/bvp13wxrH4seBgbsApQ6c
	 K1dfBvO1BqxywZ7zovf2jYoVi0kUTBYvACSzv36koWgfSJM0bpS5Gar8blQeF3uDyzHVc
	 ZbvT1p02LHnJw9AA5HuOOcgtlbthvS+DGVVGi5WO1D6rixveMXfm/ngLBHiaxfFkkmBTo
	 Ybp3QNbU0SUXQP6OYV8fIh3trvPyqfJYtvR3MpU9993/sUCTzr5vEzhaF7NNhBHUUOpxT
	 pkGnDrCw53BNbvL+IdERKQb5EdQYV+58NThkMe/fPtFtXgFWHD7SNqjcF6IYAMYg1QA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798589324;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lGg/f7TSsdr9AyWhZmomvX880WBQlMT1sWlhYwK7olg=;
	b=Bb+ym2ajNCV8g6QPqkdzLUdwoq26xMIyUE7bQGpkRzsDiKIIiQ32oxR/NJTyWhUfqUiD
	 yyJsfB5sUicI5mQ1ACMtNVBlc8dIX2222oJkRQl0QVdlz6VTyyvxXeLHvrPg4g2L6cns/
	 R8fiItnbhC2J26Se162QX80o4UR2DGHnHAHdLnseouTGH/oGQpB0leo9HRyxvDP8Q7YNH
	 3AEH5nrgoz75+mFT3qLYPUqANTv9tur9h1yINrJxltfR/t5qHqNLwwn+pSMkCIy2YSdoz
	 RpCJnKAR0ichrZQgd6t9miZDbqdbv/98uy43Tqpxi6ju5AvndnymWIU9rIq0jsK0aIg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798589324;
	bh=lGg/f7TSsdr9AyWhZmomvX880WBQlMT1sWlhYwK7olg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n06pAkqA2HyN+P91XZyRQ6F7RYXea0JYS4YvsaKcxVm2swqQFT/yEXRLZ8J5IAClQ
	 QCQKfNUc8l1Bwm8qrW6bqIeBme8dhJuQv1h2gvRiULhC+aq0ft6TYlZB/4VNKootoD
	 Qc4wATv78TdZQrZVnE4ipLusSoA722Jk88lpG3p/a+vt15PNCkATbmEKrs4EojPciz
	 ghIl21fwK/+1X4HlXASUuIAX3vWkWg/gKAa3g2nsp/LuCvqpJYNmas75RFbdhM5VIF
	 VfB26ZrVf4Tq0ILvmTWr/5hBKSu13vx3PzqvEsH9VDSJJHgurZa0GUgq3MGnYwWTEA
	 QZwO3l61Wx5Wg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 70BB6605CE;
	Wed, 30 Dec 2026 00:08:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C1C74D7
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 00:08:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A77248083A
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 00:08:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vZSBHbxRZ7Ev for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 00:08:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 267E280839
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=156.67.10.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=156.67.10.101;
 helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256
 header.s=20171124 header.b=TIhd1NLB
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 267E280839
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 00:08:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
 s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
 References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
 Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
 Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
 bh=lGg/f7TSsdr9AyWhZmomvX880WBQlMT1sWlhYwK7olg=; b=TIhd1NLBKJDqjpl8DrbBsbFACT
 7odkhxw0TA/5Mgm77TR8kC04HY9cEoxLRzWO9Eg2KRdvPaRXRQ05eCzvGsvOPoNzz7f4ezz7LeX4F
 V6kUByghmzNTkxnLcArv/59k11szS89+D2mduiSsfQouovF2Gn5vIYo+16YLIhibxc7w=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
 (envelope-from <andrew@lunn.ch>)
 id 1xihEv-007WeH-F1; Wed, 30 Dec 2026 01:08:25 +0100
Date: Wed, 30 Dec 2026 01:08:25 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: Re: [PATCH iwl-net v2] e1000: fix RTL8201N 100 Mb/s detection on
 CE4100
Message-ID: <c010605d-bf40-4ce0-8413-03577ec8abb8@lunn.ch>
References: <20261229-e1000-rtl8201n-100mbit-v2-1-ede5cd656454@telaak.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229-e1000-rtl8201n-100mbit-v2-1-ede5cd656454@telaak.dev>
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 06:00:30PM -0500, Joseph Telaak wrote:
> e1000_config_mac_to_phy() reads the RTL8201N's BMCR into a u16 and
> tests it against RTL_PHY_CTRL_SPD_100, which is 0x200000. No bit of a
> 16-bit register matches, so the MAC is always forced to 10 Mb/s. When
> the PHY negotiates 100 Mb/s, the MAC and PHY disagree on the speed and
> no frame gets through, though the link is reported up at 10 Mb/s.
> 
> The RTL8201N updates the speed and duplex bits of BMCR with the
> negotiated result: it reads 0x3101 at 100 Mb/s full duplex, 0x3001 at
> 100 Mb/s half duplex and 0x1101 at 10 Mb/s full duplex. Test them with
> BMCR_SPEED100 and BMCR_FULLDPLX from mii.h, and drop the driver's own
> RTL_PHY_CTRL_* defines.
> 
> Tested on a CE4100 board with an RTL8201N: the link comes up at
> 100 Mb/s full duplex and passes traffic.
> 
> Fixes: 5377a4160bb6 ("e1000: Add support for the CE4100 reference platform")
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
