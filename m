Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3830606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 13:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7Pp7253X;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=YjIZoeYp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D6A76812F5;
	Fri, 18 Dec 2026 13:18:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9bSRofQJicB9; Fri, 18 Dec 2026 13:18:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0CA1D814B6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797599903;
	b=fw+qYs6tkFSRPcA1k2Uwc4Zo3NaaCgjorMSV4NIt6757kg6J8LaAC75K4qSGkCUz5cH5
	 sxX4mVGZjmwEbrPd5M3UaqNZovl1VdxNlTx1UhT/Jptsrkxif7GyIfVEw868ACd2VMhrT
	 Abmh6unqnFFqrxm+YUWcb86z2XL5Q0dsRgq3VAufKjRjRj81PikAfxAEXKVXbj2sz2rJC
	 sMggOVwwlAssPveBdxRrdOehIAuJ3Myf7Tp4uWGuBpApu+xSbbwdiuY8fbxfCTlpTH1oA
	 IPPaZznGtHX7p2HBa4bdsh7Pi8PtvdCbZhQFecrIlrsAjBQGZIta/smHqkO/pSVa7Kg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797599903;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tRpmErrj4+wJV3ZQzCoSNyz4WJWpjH9l6tWMaX8zchY=;
	b=qJwcTsFLx00Swx6mhgEj15GS3lvHCBC6RIYBDuEW/vw8VPYxjMAHMO72jxOKbDDx6M4S
	 NT/vs9Ycvmq+o6e8/ZbioZUa8iHqYsK5O7D20XkNReH46zrPZjJWl3RK/dYko5qsbSuSN
	 fiWLa/dyKsRbGjIQ4H16U48LbRhahVpLP4Y1wCsS2p5Ip4UjGFvMWgSPrZl/vBy8rl5z3
	 SqBcJ4FHcvuhrWOXCXs1i2hmkb7/jx9ypso5eUyBY7WHsjdhsYci9iWaHBB/tL6AT7Hw0
	 UUSUZrACLT9XyCcofIbMrsagzX3X260TRbW1iGznOoec/nDeeISpzu9zEbgB2FveNyg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=YjIZoeYp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797599903;
	bh=tRpmErrj4+wJV3ZQzCoSNyz4WJWpjH9l6tWMaX8zchY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=7Pp7253Xjfe1UQ2yawws3GX5+yA4FuU8C8noBh2JN/bOLMXhbUSj1w/guQ02m/846
	 u/y8j5tY5GIxK3Dnehoy2z/M3h4SzAxroErSrkswbMLF88AavEXqRNWqK/YOOC+MOV
	 aGOfuMwjbRrcZCFN6c7juKn1gnwe2im8d2nuZYI7iawxYFd0ZQyCQ0rYi8W9p8/wLq
	 IOYRrJFiB9YcjmMj5A6WCWC4IdIjwGX7KiO8ImE2NjK2WmeAPnlrH/qenYmTELDntd
	 a62RNq+crUJDgQwbAUQRRBcu6p72LdJO8yQHnnG8vxS8HwrjrUmAhaKp9hsM1QzFG+
	 AwkD0Lw7GtRsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0CA1D814B6;
	Fri, 18 Dec 2026 13:18:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 22EF2475
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:18:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 08826814B6
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:18:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mciMvgPArG1h for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 13:18:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EFCF9812F5
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com; envelope-from=aaron.ma@canonical.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=YjIZoeYp
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EFCF9812F5
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:18:20 +0000 (UTC)
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id E2EDB3FC5C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:18:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797599898;
 bh=tRpmErrj4+wJV3ZQzCoSNyz4WJWpjH9l6tWMaX8zchY=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=YjIZoeYpzzn04g7c0vesBoDxQ/UW09iRvjp8qqnxB+LWyNev4bGmBwqSWZglsatYs
 5JuAFKAEfyuNO0d9n/1PF2hibxYMh8aHZMIF3tSNIEUWg01CwarDNJrNp/BG+Rp/jV
 CPcV2qlRjC4rjywkHsfzqqPQw6ROBbYo50U3I0rlocoE+DkH1c63e9pBl69v1ILh/U
 ZZSaO4ATZF/e8SzVn21xFb5OYO2dZ5C4SmRjovrpWyOVkm2a2pAwN5oDBG0pqSSG4N
 kDFOgWe0xyD+ZOKspcD9tKB3JBe6eJdxjOZAoxwOJYQ2Y59Z+gUf1ntnO0ROngjKO3
 HCfpax8tzgSnfEun7EFyyhBc7UFB3cV7bMxB/4oiWV74NRmEGarYSSp///EFbOl2Wo
 bBy/ZUb2XIDG92/yR9h/xGevc0TYKj/M0rNvr8SnwS3O6Y4SYNN6tGwngHZ5uqeoPo
 qdGHSvX4i8SlBweGsL19+zp06StQ54T81kXFU4n4pMQYechTF3mz/ZnMH6qKjLp+o2
 l0nEOJcuAhAugF1UJyJ3LHVmH2LZQjV75O5bviu+Dij/DDBoufPiUp0QTAOjtT4G4o
 b0jpyd6p73bbcgrDNmRxyKyJ3sXWAUwaxf4JKei2EzBrfA0KcRvtOW6R5s/Nt9mNK5
 mAq/EX164zr2GEnxEr7CBXkY=
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-341eff9e381so3037155eec.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 05:18:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797599897; x=1798204697;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tRpmErrj4+wJV3ZQzCoSNyz4WJWpjH9l6tWMaX8zchY=;
 b=dRdeKsMltS2OXYKfAxExBz/Dvjc6LDWwj8V6Q4Gpp07N6xnVVA+shBvqcdWmTmnnzF
 X4HvTmh2nYEyqIZp1paZ8Hy9YvTtpyWC8BvHW+ZzQdO8gFACd5EicsOAFvlmidy9Em0s
 u8SDGzOCGg2PifK+RxXO6jY9M5o+eApv4ICchJQ5Fjur7AbRzim5QsvUGNnxLjqmOFxb
 1zj6OwST3JA2SLKronP0cj3VCYvuo4iFUPjMQWe12iqKOSFuGh+Ke22nH0Knr6vpnDOt
 qfuxdC77BEJf5AC912X0jIJcGWtn6MGLCAuXAjUeBNAm3GZgL8SM8lB9I4WgjHGJ377H
 sMfA==
X-Forwarded-Encrypted: i=1;
 AL+hErEpGBDtKtwm7sGbdMqeZipUqOUeRhdWQZ0g+qgrD/4bfFLf27qXNs+RdjAHwpS18o2w4DDFXOM9cmiowM05w2Y=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFUsdmDFWpWl9FLFM7zQNm/30PYqmlubWPvY06QU3SZzpfyLVL8
 BRNjjmXH1KNFyIAIoogY1zuU1x8FHD5ny6+MTBrd21vYRYA40yXhnFNLhtXwtr72S0k53vjzwGO
 PoF1i1CcvhDRNnGsj2zgdH4u7LQ6jN1C2QMGoiTvzbsOQzbQunJ4EzkcdGVoeOk4zws8WEdGA/B
 yNzRDevTyQNituSEnzk0ivndIUIpdmrQcDUT0MgT/+mptAPJo1OC7v5KJEmmB5dw==
X-Gm-Gg: AZFdTZfATm2RF4cmSo/jtUZabkFmbeckWv3Sv4+8KKjEvbNgXKGiuR8gADudbFMwTVQ
 a08wZqAp8SbSBV3fjUvC+KLAKma3LOMHu1zVOsHqKkEEXRZ2z/+dZsHfzpPCQlBVuyL6knjs+qN
 FK5yT27eAsPnuFZTU2Q3gq+bRzdb2DhgagTQ4VZ5DSvEGq0SrZs6qWyMvWJt+Qv3Gi8oJH0LBuc
 IsqKemUtMFo6Su0/wKkWYDv6Hto1Vv/3Q6wg7YzCGbZqfkbVJ6jagvHZWyMNBb5arykRp3pGCPZ
 SwJF3njlK2I3ilxbWnFVmM174VD7xpc53qjhx2AUPUlbdUohqlRaZ8zJlIrFPCCl1pZ8mSWMFw0
 KAupw
X-Received: by 2002:a05:701b:464e:10b0:1b6:233a:65 with SMTP id
 a92af1059eb24-1bc08bcaa1fmr5055369c88.14.1797599897115; 
 Fri, 18 Dec 2026 05:18:17 -0800 (PST)
X-Received: by 2002:a05:701b:464e:10b0:1b6:233a:65 with SMTP id
 a92af1059eb24-1bc08bcaa1fmr5055335c88.14.1797599896600; Fri, 18 Dec 2026
 05:18:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209143152.1367868-1-poros@redhat.com>
 <20261209143152.1367868-2-poros@redhat.com>
In-Reply-To: <20261209143152.1367868-2-poros@redhat.com>
From: Aaron Ma <aaron.ma@canonical.com>
Date: Fri, 18 Dec 2026 21:18:04 +0800
X-Gm-Features: Aa3M54rF443CxrAYC9Gc_KwT-W7ta0RwHgmjWz9PKQ9FCawH2cqwVjtRr12GOZM
Message-ID: <CAJ6xRxWzvrpP4UzePG76rkKC62=wVEoj=YRQzBjJ-BxQCsd6aw@mail.gmail.com>
Subject: Re: [PATCH net v3 01/10] ice: replay UDP tunnel ports after a core or
 global reset
To: Petr Oros <poros@redhat.com>
Cc: netdev@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>,
 Henry Tieman <henry.w.tieman@intel.com>, 
 Anirudh Venkataramanan <anirudh.venkataramanan@intel.com>, 
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>, 
 Preethi Banala <preethi.banala@intel.com>, Kiran Patil <kiran.patil@intel.com>,
 Dan Nowlin <dan.nowlin@intel.com>,
 Stephen Hemminger <stephen@networkplumber.org>, 
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org, 
 bpf@vger.kernel.org, Alexander Nowlin <alexander.nowlin@intel.com>, 
 Ivan Vecera <ivecera@redhat.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 10:32=E2=80=AFPM Petr Oros <poros@redhat.com> wrote:
>
> A CORER, GLOBR or EMPR reloads the DDP package in ice_rebuild() and
> ice_init_pkg_hints() clears hw->tnl, so every offloaded VXLAN and GENEVE
> port is gone from both the boost TCAM and the driver table. The
> udp_tunnel_nic core is never told about it and still considers the ports
> programmed, so the Rx tunnel offloads silently stop working after the
> reset. With VXLAN port 4789 offloaded, 64 flows that differ only in the
> inner headers are spread over all six Rx queues of the test port by
> RSS, after a CORER they all land in a single queue, the same as without
> the port. Removing the port later trips the WARN_ON() in
> ice_destroy_tunnel() because its table entry is no longer valid:
>
>   WARNING: ice_flex_pipe.c:524 at ice_udp_tunnel_unset_port+0x56/0x280 [i=
ce]
>   ice 0000:04:00.3 enp4s0f3np3: Error removing UDP tunnel - -5
>   ice 0000:04:00.3 enp4s0f3np3: UDP tunnel port sync failed port 4789 typ=
e vxlan: -5
>
> Call udp_tunnel_nic_reset_ntf() once the main VSI is rebuilt so the core
> programs the ports again. A PF reset keeps the package and the table, so
> it is left alone, and so is a PF that fell back to Safe Mode because the
> package reload failed.
>
> Take rtnl_lock around the call, as i40e_rebuild() does. It keeps the
> udp_tunnel_nic state of the netdev from being freed by a concurrent
> unregistration, and kernels before commit 1ead7501094c ("udp_tunnel:
> remove rtnl_lock dependency") need it for the port table as well.
> The netdev is looked up only once RTNL is held, because it can be
> unregistered and released while the rebuild waits for the lock.
>
> i40e fixed the same problem in commit 1f190d936948 ("i40e: Reprogram
> port offloads after reset").
>
> Fixes: a4e82a81f573 ("ice: Add support for tunnel offloads")
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---
> v3:
> - take rtnl_lock around udp_tunnel_nic_reset_ntf(). It protects the
>   udp_tunnel_nic state against a concurrent unregistration of the
>   netdev, and kernels before commit 1ead7501094c ("udp_tunnel: remove
>   rtnl_lock dependency") require it
> - look the netdev up only once RTNL is held, it can be unregistered
>   and released while the rebuild waits for the lock
> - skip the replay when the PF is in Safe Mode
> - commit message updated to match
> - dropped the Tested-by and Reviewed-by tags because the code changed
>
> v2: https://lore.kernel.org/all/20261207102028.1027184-2-poros@redhat.com=
/
> v1: https://lore.kernel.org/all/20261002130752.2597259-2-poros@redhat.com=
/
> ---
>  drivers/net/ethernet/intel/ice/ice_main.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
>
> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 9644b25e793557..536251abb84e05 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -7802,6 +7802,19 @@ static void ice_rebuild(struct ice_pf *pf, enum ic=
e_reset_req reset_type)
>         if (vsi && vsi->netdev)
>                 netif_device_attach(vsi->netdev);
>
> +       if (vsi && reset_type !=3D ICE_RESET_PFR && !ice_is_safe_mode(pf)=
) {
> +               struct net_device *netdev;
> +
> +               /* The netdev can be unregistered while this waits for RT=
NL,
> +                * so look it up only once the lock is held.
> +                */
> +               rtnl_lock();
> +               netdev =3D vsi->netdev;
> +               if (netdev)
> +                       udp_tunnel_nic_reset_ntf(netdev);
> +               rtnl_unlock();
> +       }
> +

Hi Petr,

your patch and mine overlap =E2=80=94 Przemek suggested we agree on one cal=
l
site for all reset types.
May I ask to carry the replay in my series:
my v4 in that thread reworks the same spot in ice_rebuild(), and
the rework needs it =E2=80=94 the replay has to run right after the package
section, before the PF VSI rebuild.
I will split it into a new patch in v5.

https://lore.kernel.org/all/20261208080908.109246-1-aaron.ma@canonical.com/

Resend as text mode only, sorry.

Thanks,
Aaron

>         ice_update_pf_netdev_link(pf);
>
>         /* tell the firmware we are up */
> --
> 2.56.1
>
