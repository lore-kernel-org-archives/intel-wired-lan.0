Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F08C606A329
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 15:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ryyhfQ3K;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Won9zDf0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F0936606A2;
	Sat, 12 Dec 2026 15:11:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 60vV_t3A4D-5; Sat, 12 Dec 2026 15:11:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 289CA606AE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797088299;
	b=duPsg58hab6j1+6HEpU9UbDm4zQat9HJBtPfRJKzytiyRiES5lkbHscKZ0XICnBeS+7y
	 jUCZSeYTGkLKX6tNFFB9mxlnRZ6R2OzR1lPSlW0/W5os85DNdxUaGwYGbN8WMgzzxN8hN
	 HSY8+qwrQwprn0fsNZZnvEQ5eaLMjbX5MbnAfNIObtf3rvWcdXvWDrt5oEWVdZHUAzhFZ
	 oMCdU2ZfIXGtHql+uPOg9XuEbou/M2HsfIcuDlrNNzzKnygAMuUZnvrma1jgNnQIRo9c4
	 qm0pvVXkSceFZH1hyQXsjbqd+jolayNvTa+qQKKxR5BwkJvy6dyP3NvB0Nb/QemiUfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797088299;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VLtt/KXj1C7meZwDs8xmb0gR2XeG+QD9Ad4Wyu1Toyg=;
	b=BLvE7aa/AaY7SZCF3DyOZpTu8TFS2lDJ6MdbiGTcWzaE3cIpkxigoVxZU7jIbmSvx+y8
	 eLoarV74JGIUwugHUGt/wMCkK76ANZeqSDIWgmZcXoyLgWroT4Kgy0CDI1wkq3IvYe9VU
	 Ef38MntrbIbTVEaNI+5MnK9ZO03JPCPuhRWlta1JMW0qRRciniQPgcY3dyejML9zYAXz+
	 TzuBxssaZlE+fJGRypoWSrpWNhNac4iqXfJYPXBJA8LAQcoblBUEg0rjafYYlXDNlWA+U
	 1Pdol/U6GmkKGGwOBrHK4WurAMqYFMIRSb8MRiafV5oJWId1N3BAreh++0jmTHer+6g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797088299;
	bh=VLtt/KXj1C7meZwDs8xmb0gR2XeG+QD9Ad4Wyu1Toyg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ryyhfQ3K4hIlcMrkJ+GcrHUey4qk8V5x37YLAiDCjqz9iEsya4R6buRRkfseyuUGn
	 kbb4HG4WNbJDj92nWvXR6Ycm2cSO0IDqzbW/os/2zygn2Fdb/v6NeOkbuyxwtWEYn+
	 KSIJx5w+fwZXaxwDvnX8etveItg7dXgnyr2JrsYKWvQbt2EjlN+rWxfBE0rbWYTi4V
	 EdOHKNeqkDuyFh1QYUlFCG9nlN7Azvn9WfR860qCvYQXgmLdTiodVByoD0ZHhgH2Lh
	 0qXkwJ6+evyP56u2ZnMbGE1SMaY6OBxXOvEk/515oMO+qlMTAvmT2UcrgfylBVUZmz
	 15evyjvUekDFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 289CA606AE;
	Sat, 12 Dec 2026 15:11:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BCB125E
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2DE1C40AAB
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EBF7mxfVJgZf for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 15:11:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1D3AC40C1F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Won9zDf0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1D3AC40C1F
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D3BF960F92;
 Sat, 12 Dec 2026 15:11:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0D211F00936;
 Sat, 12 Dec 2026 15:11:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797088294;
 bh=VLtt/KXj1C7meZwDs8xmb0gR2XeG+QD9Ad4Wyu1Toyg=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=Won9zDf0PRQej+DyPsVgV9gzovkVZ/Wn63/iKkcNNpPXpm4+NYiI5BFrVizHiM5xe
 8jQAkpf2YJSbGeNBjcoVJA9d/RFsDiuyKMS96EjIZ5nDk7Pr2g6hZRRIj7quQSWT3D
 4hw9vCHvHfmToxSQnQQc3TOneh+W2IaaNqD/m61Af/eaXM2Nzj7KcsMZXC/ruA52zP
 AY3uq7pRV/FSPQXQuqIuhTozOAA7VB9rGIRNd1wr3QkUeCDLmS2LcyH44jAwhPM29q
 68UORjQ8urI26GeWhp9zz+9SqouhtAll1MxXEaHnURIs5G64p77SWe3ulxA6selM7x
 CfeecDMow/xOQ==
Subject: Re: [PATCH net-next v2 03/11] ice: add Tx descriptor builders and
 header length check
From: netdev-bot+sashiko@kernel.org
To: magnus.karlsson@intel.com
Cc: netdev@vger.kernel.org, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 bjorn@kernel.org, kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org, 
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com
Date: Sat, 12 Dec 2026 15:11:33 +0000
Message-ID: <179708829327.3148.3409245199796749897@kernel.org>
In-Reply-To: <20261208120959.1194255-4-magnus.karlsson@intel.com>
References: <20261208120959.1194255-4-magnus.karlsson@intel.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message says "No functional change intended".

--

ice: add Tx descriptor builders and header length check

This commit adds ice_build_tx_desc_offset(), ice_build_tso_ctx_qw1() and
ice_tx_hdr_lens_ok() to ice_txrx_lib.h. ice_tx_csum(), ice_tso() and
ice_features_check() now use them, in preparation for AF_XDP USO in
zero-copy mode. The new header length check also requires IPLEN to be a
multiple of 4 bytes.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index e49edf97f5d39..d460306233eda 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -9755,12 +9756,8 @@ ice_features_check(struct sk_buff *skb,
>  	if (gso && (skb_shinfo(skb)->gso_size < ICE_TXD_CTX_MIN_MSS))
>  		features &= ~NETIF_F_GSO_MASK;
>  
> -	len = skb_network_offset(skb);
> -	if (len > ICE_TXD_MACLEN_MAX || len & 0x1)
> -		goto out_rm_features;
> -
> -	len = skb_network_header_len(skb);
> -	if (len > ICE_TXD_IPLEN_MAX || len & 0x1)
> +	if (!ice_tx_hdr_lens_ok(skb_network_offset(skb),
> +				skb_network_header_len(skb)))
>  		goto out_rm_features;

[Severity: Low]
The commit message says:

    The IPv4 and IPv6 header lengths that reach them always are.
    No functional change intended.

Does this hold for the value checked here? skb_network_header_len() is
transport_header - network_header. It is not the IHL or the IPv6 extension
header length.

For CHECKSUM_PARTIAL skbs built from a virtio_net_hdr (tun/tap, vhost-net,
AF_PACKET with vnet_hdr), the transport header comes from the untrusted
csum_start:

include/linux/virtio_net.h:__virtio_net_hdr_to_skb() {
    ...
		if (!skb_partial_csum_set(skb, start, off))
			return -EINVAL;
		if (skb_transport_offset(skb) < nh_min_len)
			return -EINVAL;
    ...
}

That code checks a minimum length but not 4-byte alignment. tun_get_user()
then resets the network header to L3 and keeps that transport header:

drivers/net/tun.c:tun_get_user() {
    ...
	skb_reset_network_header(skb);
	skb_probe_transport_header(skb);
    ...
}

Take IFF_TAP with csum_start = 36: skb_network_header_len() is 22. The old
check accepted 22 because it is even. ice_tx_csum() then encoded IPLEN as
22 / 4 = 5 dwords, which is 2 bytes short of what the stack asked for.

With this patch, ice_tx_hdr_lens_ok() rejects 22, and ice_features_check()
clears NETIF_F_CSUM_MASK and NETIF_F_GSO_MASK. These skbs now fall back to
software checksum and GSO. The inner check below changes in the same way,
from len & 0x1 to len & 3. This logic is unchanged in the final state of the
series.

The new behaviour looks more correct, but it is a functional change. Should
the commit message describe it? Or should it be split out as a separate fix
with a Fixes: tag?

>  
>  	if (skb->encapsulation) {
> @@ -9777,8 +9774,9 @@ ice_features_check(struct sk_buff *skb,
>  				goto out_rm_features;
>  		}
>  
> +		/* IPLEN is encoded in dwords, see ice_tx_hdr_lens_ok() */
>  		len = skb_inner_network_header_len(skb);
> -		if (len > ICE_TXD_IPLEN_MAX || len & 0x1)
> +		if (len > ICE_TXD_IPLEN_MAX || len & 3)
>  			goto out_rm_features;
>  	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120959.1194255-1-magnus.karlsson%40intel.com
