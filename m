Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E0E606A31F
	for <intel-wired-lan@archiver.kernel.org>; Tue, 29 Dec 2026 19:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=g4Tj5aVu;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=wX0Bm2wz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4916B40311;
	Tue, 29 Dec 2026 19:16:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jXKuYlm1egN3; Tue, 29 Dec 2026 19:16:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BCBEB40357
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798571794;
	b=dT+Tj51VF3Fg4wC/O97VlP2mWQi3HpCB2J1+8O4VrhyY9ytDTC6nhQm/JLR2slgeTxaZ
	 PSbn4UeFNQW3HLpxokptnb4mefyyaa9XSCPCe1scVBS4KCvWM6hv4wjCF2c6dYuoKU7mk
	 acPhdn/Jspb6LlN0i3oRitJ11Hcc01i+szHi9Dd+7qJ4lYENelljZp+PhOXRgw/hVEnPl
	 TbBXiJFWcV4igbLWIHNyCxCKvrjv8nXCiMKuSu2O+9CM0A3FPG92fJ4NRS9ijg3vyem9w
	 yIz+yyeVA9t9HfE3NssFCk5zvvQU3bYWcpM2sCSHzsDgLZOOs3Hes937FM/1Yvn6ltw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798571794;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PV9JDfhQ0xvFLQFahBIFOHlWCqLg+4jMULONjEr9Bec=;
	b=E3pR4rpDgoq6BTyMrZkIDH7Ep/25V8lmrT2XMHXCLnL1OKIF9G5dao9mWV66dJr2+C6h
	 oBg0+aOb625VC70kF5Jwr0kS0R9bSMdICCKsLepcMgMyAdJQ6lxTFUwNp+i/5qCR+qYXO
	 Wi/JYV+EmGmsevHxiV45GYRJpuYKB8+GysDl0llAhFFY8uj529E6UKQZsCSKqRoTvHZ7r
	 L1GTiJJ80OD++hie46SvmOXTGAuEBd/ydtUwKEURXras5cJ6FiPkyzFABc/bX7+KM850F
	 3eHAPmqHgYKTV1jCJHuitTYHcBscwqxdcNTJrn9dVsn+++CipJTDv6oQcEJIE8BqdQQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798571794;
	bh=PV9JDfhQ0xvFLQFahBIFOHlWCqLg+4jMULONjEr9Bec=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g4Tj5aVulNNkWws66+XhW9SFkwDPen9x99m8L+JCKhnDzndPjDYkbKU4Hip9y1B5S
	 rjUJOsV8F/zkWAKJUIO4tvmlVit1dwRYLGlAaBbWbg7AXG29dAxQgYKvCxOK1zJCJk
	 bE9RuZ3rDeposoUixm+CT4SOKr0MMPy91geTI5jWPIARzw0JssrbpT8IMLl4KAIJJs
	 bo+oqIM02b3WyIoMamF01/65jd/o4DcmrP/KOYghQ+5EZElu0gF2w7C+ovTUtrLBDq
	 CNBjuUvzb3qBXSgnkgC+8M9qZN7KNnVY5BkkrrAv9pEZrVDQ+3qzabldu7RkJhrjDc
	 xHz6Z6mbUQgsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BCBEB40357;
	Tue, 29 Dec 2026 19:16:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7A7C943
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 19:16:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6C8D6606A8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 19:16:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5XYTk2MMdyRA for <intel-wired-lan@lists.osuosl.org>;
 Tue, 29 Dec 2026 19:16:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org ADC23606A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=156.67.10.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=156.67.10.101;
 helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256
 header.s=20171124 header.b=wX0Bm2wz
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ADC23606A3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 19:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
 s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
 References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
 Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
 Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
 bh=PV9JDfhQ0xvFLQFahBIFOHlWCqLg+4jMULONjEr9Bec=; b=wX0Bm2wzcRuztb0k4ohUP5ZWrP
 4eBxgfsDE4LBq5xbL/xw3bNM8SFcHCE7Ph7a4VKl9hjax4Dmr73/8SISQyh0f70SFN2Ed1vzeE03i
 DiEbEA5obzqBHh8Yx+rK+Ao0+9LEQM20/qqVO6ODGkNpICCpAdGTn5TKACBhJUDnqYoE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
 (envelope-from <andrew@lunn.ch>)
 id 1xicgB-007Uyn-0C; Tue, 29 Dec 2026 20:16:15 +0100
Date: Tue, 29 Dec 2026 20:16:14 +0100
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
Subject: Re: [PATCH iwl-net] e1000: fix RTL8201N 100 Mb/s detection on CE4100
Message-ID: <153132a2-fd3c-4760-a38a-f8a2b1899e73@lunn.ch>
References: <20261228-e1000-rtl8201n-100mbit-v1-1-824037771309@telaak.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228-e1000-rtl8201n-100mbit-v1-1-824037771309@telaak.dev>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 05:58:00PM -0500, Joseph Telaak wrote:
> e1000_config_mac_to_phy() reads the RTL8201N's BMCR into a u16 and
> tests it against RTL_PHY_CTRL_SPD_100, which is 0x200000. No bit of a
> 16-bit register matches, so the MAC is always forced to 10 Mb/s. When
> the PHY negotiates 100 Mb/s, the MAC and PHY disagree on the speed and
> no frame gets through, though the link is reported up at 10 Mb/s.
> 
> The RTL8201N updates the speed and duplex bits of BMCR with the
> negotiated result: it reads 0x3101 at 100 Mb/s full duplex, 0x3001 at
> 100 Mb/s half duplex and 0x1101 at 10 Mb/s full duplex. The duplex test
> already uses bit 8. Test bit 13 (BMCR_SPEED100) for the speed.
> 
> Tested on a CE4100 board with an RTL8201N: the link comes up at
> 100 Mb/s full duplex and passes traffic.
> 
> Fixes: 5377a4160bb6 ("e1000: Add support for the CE4100 reference platform")
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> ---
>  drivers/net/ethernet/intel/e1000/e1000_hw.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.h b/drivers/net/ethernet/intel/e1000/e1000_hw.h
> index 95cdd17134e5e..278233e3fded7 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_hw.h
> +++ b/drivers/net/ethernet/intel/e1000/e1000_hw.h
> @@ -2902,7 +2902,7 @@ struct e1000_host_command_info {
>  #define RTL8211B_PHY_ID    0x001CC910
>  #define RTL8201N_PHY_ID    0x8200
>  #define RTL_PHY_CTRL_FD    0x0100 /* Full duplex.0=half; 1=full */
> -#define RTL_PHY_CTRL_SPD_100    0x200000 /* Force 100Mb */
> +#define RTL_PHY_CTRL_SPD_100    0x2000 /* Speed.0=10Mb; 1=100Mb */

I know these old intel drivers like to be a world of their own, but
can you try using the defines from mii.h. That will avoid silly errors
like this.

    Andrew

---
pw-bot: cr
