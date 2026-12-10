Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E02606A327
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 14:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=DTfwrizB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hj8CUM3V
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5A99F82024;
	Thu, 10 Dec 2026 14:33:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SdnX9OJyMgnf; Thu, 10 Dec 2026 14:33:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8769382016
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796913219;
	b=jBuILcsXvyv+Zj8cKlgO3OoCS1Dp7apZa/mwchOv0XZRFpttv5DOsyx/Rr4ZjN2MWQxO
	 TdWJtmQ3YtGNW2/zGvRA4Lnsx+fTD2DFDJu3UB6tNcrm6C3P4HMK58biIvJYAp0wZmPw6
	 qaYzRe94kbUUpeEuCMjZroECrr6dygtsLq4P21+iPSF9xgXQxMPWJo3fmqr3t3I6V/3GK
	 jowQpgl6XvVrI1SfmLPnbKNcofqU1CMHhaLxLv93I+Rc9OTmvhWpd94rupEET5e9A9gPm
	 7aJISF2ejleESGTvL5nxbTDRD3wY8gVrYRydv7UHvBPo0BEbImPb9HzuN1YgFTEgz5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796913219;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=XhnowguCIwK2FuofSnxg+uQwcc74KHA7ayd8EAzU+Ng=;
	b=Q2HWrVY4kqtWcNELY5spR+2WCiBpX60Vh++Ub5EX8KUO/mWCMP3L+diRDDCqOcIIqc4+
	 p8cPjSLsI6Sb8S0pb3WnrYi726H5Z46gLPCmZmGyzwrOFDHVYVvpEq1JuCyX9HwfYXMOr
	 ccLb4f8OY9O1OEGQhfnPXq84FjB3Ye9RZ1eg9PacJrZXsUpc1IqUuMkL00mN2r0Xmefcm
	 SHLHtOXqKkKTTLINlHSd2slpa5xyZOd8FxfkzRucFlKTHMlxRLi1LX8TOC9fDicgCQ6wl
	 yVGVen2Dqy+98BEi7eXKD8DoTKVgYz3+0+/IQqdbEC0Q2DRFDrQ061RKRjaOf887fFg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796913219;
	bh=XhnowguCIwK2FuofSnxg+uQwcc74KHA7ayd8EAzU+Ng=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=DTfwrizBlb9VESMXDOMG1p4A7ljRKrfEKHjCn+oPIZzifEW8KdRpg9PeJp+aL2rih
	 vBtPbyLe6EmkTJHk47OMsP/1UG9OAkJNt0UBherZD4X1S82Gy8J5HqX4vegkANTkxj
	 xAVSm7tHwWHprcqu0vaOU+KFg3fCpx+wVZZg0H3ugUMJidksHWq7Es34tdSiY+KFV4
	 G685eG9OLTf/g1zhE9LBWUtNRYZGgOu5yX5S2+BOq9C/HfbVmg2xVuFEMaFj5nUAme
	 b7jVVCl7iiS44I8TrYtHplcwDs9nC1TQA+O+4yHHBazSHInpOglv/qSzcyTKDpG2mB
	 D74D12n7rDFBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8769382016;
	Thu, 10 Dec 2026 14:33:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 52479317
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:33:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 502AD60684
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:33:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VizIj7u3qRTP for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 14:33:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 50C8160671
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=hj8CUM3V
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 50C8160671
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:33:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8331D44187;
 Thu, 10 Dec 2026 14:33:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A1981F0092B;
 Thu, 10 Dec 2026 14:33:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796913216;
 bh=XhnowguCIwK2FuofSnxg+uQwcc74KHA7ayd8EAzU+Ng=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hj8CUM3VYYNRaOZoEHzVPcXL/Qwwkpf53xqDED8tCfyFyY/r3S5Se4G34mhs1GdBc
 0nUna2QhiEJGpJK4v7AOT4tEFWHMmuU0RAcb7BQQ7iMFA86pVAaLQq33QzzKeBLfEQ
 do0EzE3kNrPBt1cLGEemBCqBpWPty17HL1tuXlvCJAjK3mXdB0a3V53NdJDvJ/Syin
 Hw4enA715gI0Af0pKWgdHHIT2TSEKOR9uofu3TZqpkAQsrlCFtBXhZyDsr/VvGfY+d
 Uiosw2B4mI5G0UIdEn6hh1XM6UJFP/A2ksbeqUEwnOLL/rLMyQ5GpXRC8znUPi7hSx
 KOpKfgyMQ/d2Q==
Message-ID: <sashiko-outbox-261299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 10/10] ice: fix unsigned stat widths
To: "Petr Oros" <poros@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
In-Reply-To: <20261209143152.1367868-11-poros@redhat.com>
References: <20261209143152.1367868-1-poros@redhat.com>
 <20261209143152.1367868-11-poros@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:33:35 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ice: unlocked u64 stat widening risks 32-bit tearing in struct
  ice_vsi
--

commit b74011daec969189594e6cac3a2c1ea1768e23d4
Author: Petr Oros <poros@redhat.com>

ice: fix unsigned stat widths

This commit widens tx_restart, tx_busy, rx_buf_failed, and rx_page_failed
in struct ice_vsi from u32 to u64 to prevent 32-bit truncation of the
summed per-ring counters.

> diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/=
intel/ice/ice.h
> index 432da05c48c08..a14e290ef27af 100644
> --- a/drivers/net/ethernet/intel/ice/ice.h
> +++ b/drivers/net/ethernet/intel/ice/ice.h
> @@ -345,10 +345,10 @@ struct ice_vsi {
>  	u64 tx_linearize;
>  	DECLARE_BITMAP(state, ICE_VSI_STATE_NBITS);
>  	unsigned int current_netdev_flags;
> -	u32 tx_restart;
> -	u32 tx_busy;
> -	u32 rx_buf_failed;
> -	u32 rx_page_failed;
> +	u64 tx_restart;
> +	u64 tx_busy;
> +	u64 rx_buf_failed;
> +	u64 rx_page_failed;

[Severity: Low]
Can widening tx_restart, tx_busy, rx_buf_failed, and rx_page_failed to
plain u64 cause torn 64-bit reads on 32-bit architectures?

CONFIG_ICE does not depend on 64BIT, so 64-bit accesses split into two
32-bit operations on 32-bit systems.  Because ICE_VSI_STAT() records
sizeof_field(), __ice_get_ethtool_stats() now reads these fields with
plain *(u64 *) loads under rtnl_lock, racing with ice_get_stats64():

CPU0                                CPU1
ice_get_stats64()                   __ice_get_ethtool_stats()
  ice_update_vsi_ring_stats()         ...
    vsi->tx_busy =3D ...                  *(u64 *)p  <-- torn 64-bit read

Across a 2^32 rollover, ethtool -S can return a bogus counter value off
by 2^32.  Protecting these counters with u64_stats_sync would prevent
tearing on 32-bit kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143152.1367=
868-1-poros@redhat.com?part=3D10
