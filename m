Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8654606A31D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 15:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Eu5s/NRe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDyDquoh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9C18080D34;
	Sat, 12 Dec 2026 15:11:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6wxqnmkuxtOO; Sat, 12 Dec 2026 15:11:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A11B680D80
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797088305;
	b=fc8c5did64inbqWwurgUaPdUAZ7XbBXvaItlKsEf5hTYe77CSQwp3ktOjbDQKgktA8eE
	 7EZgfUrVzyomzdcAJm2NOYmvF/oRnmVxbCO9xAlo2cqbtEixT2VALDtoUC+KPti9YbSR1
	 A+v2NGf1dy3P77M52Mxy5pMHFBiwuUtrUagrB7m01ZhvaUtGNVm5ibdl6jrQB5cON4T9w
	 NseF+vMUZqJeuo7X9HMylHPNvM5OLDd2DNHrYrIk1bPTHLK2s5i7AYPsLBg2EIX/t8BaB
	 qRrWB4Dvw2XOK3oRs09i0mJrtYB0g2CLrTVBFtTncTlcGLDN3j1YGRriU7c+SFFxamg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797088305;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=uL9S1NSlTH3RkjjKIwU8YXJSBGCtGy0Q+oCWIe42ohY=;
	b=E19psCk90h43TKcqwJmPHXL0BmnD1GLhyNya76HRPr96SmW3PR/Qe2nByhaYReQbCPv0
	 Yuc0o3chJ5m/6AAqDwgj5kM3FlZEIwrDynGnxB7jgMBSSTql/nWcydq2IshJpBc5FYOPO
	 vmHGlINdWywO6S/8gPBePVfOTCS9U+ONBk+Qa6z18pF7rYgSgtmB3qANhTjncCIQbE+/n
	 s0BJ7bWFVGHMkyEw9Vc+KIKaifxMyqHnyN28GnIyQiLqVqjv+r+duWxH2dX5cnCka7yRg
	 iaHAs8MZN5ccUuh2SXr1SKm5oN3P9awO5ttaSMw45e8Dsosj0LUqbNdrkye0u5DsVTw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDyDquoh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797088305;
	bh=uL9S1NSlTH3RkjjKIwU8YXJSBGCtGy0Q+oCWIe42ohY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Eu5s/NRepQvYiNp6zqlmstlUV6szHdVo4A1C+5ahJUrdmIdz+sTA3VSsp0hkU8EGH
	 DBtGTctBUj3ht9p5dVOW+yQTOJcZ23zQlXfHw2+tfSGCg7DK0MwPOrGfGveWCdZWew
	 C9BvoMrbPFqDTVxVS5/Wlwcqz+bzP4qHwE2A2luzPo9covvig6nedZqWCMB6ZaI/4/
	 woYnwkj1JGkY7vUdtbpg9gHMATihKZCyZD9I9ctHB4wovPYH40NFOIjIAram4zvBDV
	 Sml6Lwu1FzeH9qGQxRUvbsLZrNoNQY7wIwwVn5QKzeongjz2FSrMk6i5fFe0fUNvqL
	 k7eKitSgDRL8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A11B680D80;
	Sat, 12 Dec 2026 15:11:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C1377325
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A73D480D86
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AY4BuEtt8won for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 15:11:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7286180D1E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=dDyDquoh
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7286180D1E
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 87D7A451C3;
 Sat, 12 Dec 2026 15:11:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 942AB1F00936;
 Sat, 12 Dec 2026 15:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797088300;
 bh=uL9S1NSlTH3RkjjKIwU8YXJSBGCtGy0Q+oCWIe42ohY=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=dDyDquohSSuxS6z8ZqpMZSQsDfLZ3o9Yz5AgKF4s8fVBKZ4XoFzRrTo3wxCk4O4dy
 75yX1e7OmT1MWeiXXrno+6+Vr7lkSeiR6+22gFsiOTP1Rfm5CxnEcGLA5A1Rf5D42O
 rX8UnsB7r/uotCKOu149uZB2gWE9vu2fNreZ2ajV3V9GuCElCBrFWzZr3TBjmyPLD+
 isMB6emeeVDzclQ4ip1Z5e5icevtn6VHA6SnCYp36UonZg0Gl5mFHL4xLoPnlZgjpz
 8OCczhmlpkbg6FLaGKIv2/kumPalPuS3boHezFjUdYGbVmg6oKhb40Vr4/KuOAAulc
 FeJdJGVdnwBvQ==
Subject: Re: [PATCH net-next v2 10/11] selftests: xsk: add USO cases
From: netdev-bot+sashiko@kernel.org
To: magnus.karlsson@intel.com
Cc: netdev@vger.kernel.org, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 bjorn@kernel.org, kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org, 
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com
Date: Sat, 12 Dec 2026 15:11:39 +0000
Message-ID: <179708829913.3148.17465925997201066680@kernel.org>
In-Reply-To: <20261208120959.1194255-11-magnus.karlsson@intel.com>
References: <20261208120959.1194255-11-magnus.karlsson@intel.com>
X-sashiko-severity: Medium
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In zero-copy mode, `_setup_uso()` in
  tools/testing/selftests/drivers/net/xsk.py decides whether to run the…
- [Low] selftests: xsk: _setup_uso() checks capabilities after
  _setup_nic() mutations

--

selftests: xsk: add USO cases

This commit adds the USO and USO_MULTI_BUFF cases to the xsk selftests.
They send USO requests with Tx metadata and check the segments that arrive
at the receiver. xsk.py skips these cases when NETIF has
tx-udp-segmentation off or, in zero-copy mode, does not report tx-uso-zc.
It also turns UDP GRO off on the remote interface.

> diff --git a/tools/testing/selftests/drivers/net/xsk.py b/tools/testing/selftests/drivers/net/xsk.py
> index c24d30f77f433..3e0c78182ccd2 100755
> --- a/tools/testing/selftests/drivers/net/xsk.py
> +++ b/tools/testing/selftests/drivers/net/xsk.py

[ ... ]

> @@ -281,6 +294,23 @@ def _setup_nic(cfg, case, udp_port, ctrl_port):
>      return queue, _max_skb_frags() + 1
>  
>  
> +def _setup_uso(cfg, case):
> +    """Skip a USO case that the DUT cannot run, and turn UDP GRO off on the
> +    remote interface until the case ends."""
> +    feat = ethtool(f"-k {cfg.ifname}", json=True)[0]
> +    if not feat.get("tx-udp-segmentation", {}).get("active"):
> +        raise KsftSkipEx(f"tx-udp-segmentation is off on {cfg.ifname}")
> +    if case.mode == "zc":
> +        dev = cfg.netnl.dev_get({"ifindex": cfg.ifindex})
> +        if "tx-uso-zc" not in dev.get("xsk-features", []):
> +            raise KsftSkipEx(f"{cfg.ifname} does not report tx-uso-zc")

[Severity: Low]
Could the capability checks in _setup_uso() run before _setup_nic()?

Right now _test() calls _setup_uso() only after _setup_nic() has:

- turned ntuple-filters on for both cfg.ifname and cfg.remote_ifname
- taken the queue out of RSS with ethtool -X
- installed the steering rules through _steer()
- deferred _restore_rss() and the rest of the teardown

Only then does _setup_uso() check tx-udp-segmentation and tx-uso-zc
in xsk-features, and raise KsftSkipEx.

Those checks are read-only and do not depend on anything _setup_nic()
sets up. The xsk-features lookup also repeats the cfg.netnl.dev_get()
call that _setup_nic() already makes.

As far as I can see, only ice sets tmo_supports_uso. On most zero-copy
capable NICs, every zc USO case therefore goes through the full NIC
setup and teardown just to be skipped. On a NIC with
tx-udp-segmentation off, all of the USO cases do.

The comment in _setup_nic() notes that turning ntuple-filters on or
off can reset the NIC. That could mean a link bounce on both hosts for
each skipped case.

Nothing fails because of this. Would it make sense to split
_setup_uso() so that the skip checks run before _setup_nic(), the way
_reserve_hugepages() does for the UNALIGNED cases? UDP GRO would then
be turned off on the remote interface only once the case is known to
run. The gso_max_segs check that the later "add a case of invalid USO
requests" commit adds to _setup_uso() could then also go before the
NIC setup.

[Severity: Medium]
Is tx-uso-zc enough to show that the zero-copy USO cases can run on the
queue under test?

tx-uso-zc only reports what the driver can do. netdev-genl sets
NETDEV_XSK_FLAGS_TX_USO_ZC whenever xsk_tx_metadata_ops->tmo_supports_uso
is set, and ice sets that unconditionally in ice_xsk_setup_metadata().

ice can still turn USO off for a given queue in ice_xsk_cfg_uso_slots():

drivers/net/ethernet/intel/ice/ice_xsk.c:ice_xsk_cfg_uso_slots() {
    ...
	if (!pool || !pool->tx_uso_supported ||
	    ring->vsi->num_xdp_txq < num_possible_cpus() ||
	    !ice_xsk_uso_ring_fits(ring->vsi, ring->count, pool)) {
		ice_xsk_free_uso_slots(ring);
		return 0;
	}
    ...
}

This happens in three cases:

- the XDP Tx rings are shared (fewer XDP Tx rings than possible CPUs)
- the Tx ring is too small
- the header pages cannot be allocated when a ring with a bound socket is
  reconfigured

When xdp_ring->xsk_uso_pages is left NULL, ice_xmit_zc() skips the
metadata path:

drivers/net/ethernet/intel/ice/ice_xsk.c:ice_xmit_zc() {
    ...
	if (xdp_ring->xsk_uso_pages &&
	    ice_xsk_needs_metadata_path(xsk_pool, descs, nb_pkts)) {
		pkts = ice_xmit_zc_metadata(xdp_ring, xsk_pool, nb_pkts,
					    &total_bytes);
	} else {
    ...
}

Each request then goes out through ice_fill_tx_hw_ring() as a single
unsegmented frame, with no checksum offload.
Documentation/networking/xsk-tx-metadata.rst describes this behaviour. It
also says that such a request is not counted in tx_invalid_descs.

In that setup, validate_tx_no_invalid_descs() in test_xsk.c still passes.
Its comment says tx_invalid_descs is the only sign of a bad request:

/* The kernel drops an invalid USO request and counts it in
 * tx_invalid_descs, which then is the only sign of it on the TX endpoint.
 */

The RX stream expects one entry per 1400 byte segment. Wouldn't the
zero-copy USO and USO_MULTI_BUFF cases then fail with an RX timeout or a
mismatch instead of being skipped? Nothing in the output would point to
the queue configuration as the cause.

This also seems to remain true at the end of the series. The later commit
"selftests: xsk: add a case of invalid USO requests" only adds a
gso_max_segs check for USO_INV_REQUESTS to _setup_uso().

Could _setup_uso() skip the case when the driver cannot use USO on the
queue? Two possible signals are fewer XDP Tx rings than possible CPUs, or
the driver's "USO requests on queue %u are ignored" warning.

If not, could the docstring and the validate_tx_no_invalid_descs() comment
at least document these conditions?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120959.1194255-1-magnus.karlsson%40intel.com
