Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACE7606A32D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 12:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wHAwq4I0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQQHMsru
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 509EA404F5;
	Wed,  9 Dec 2026 12:11:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UuIsXn7grwG5; Wed,  9 Dec 2026 12:11:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D89BE404D0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796818282;
	b=sLULv7DRJZc2vyivJPZsKWlDFm3IvSvHNSXBbPllTlXnmohiqMKf52xcKdRu73mtr2r0
	 gJTf/dGfGS36nlPbuwPVem3mhi37SVPfAVKbRiQkTrIFMtaADQfHzoQRf/iTsSs0DgOF5
	 uBSNpDFcv5GBr4qhReoGMDIMYi+3zYJXavMqdojrMwjY/YajI1DMQ/vd529Jq8HVjvglD
	 Iw77oiVO2V8IxuVQLWFu/Vj/kUpnWmYt76CGrQQPuESdSudyJYBnKTnsb8gZn9o9y6urE
	 01tP2ocBO4nxtQmq1mdpHCzTJJElMupHPgSzYzW4XI4egFIPov0JiXvja1H4qRurDgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796818282;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=M8w1rHorTkeUzOnQ2OMw7bN7Ig9qu5elA4GwGZFQds0=;
	b=b6CXLjja/YyRsm1NVqF7PvjHnIlVdMraznh8XJ4jyK5ypTfY0olo/Bx9CPhbBJ9VWP9u
	 9lE2Z2RwIRSVdqnCHXCQ0XwQUPkA8Kz2tHDy/vSW3oMM12T6atrwZkOqYYz12B9XFa5Ez
	 +B4hMslb6F+JRLkPJcHmvfcgv/LGv2IvnsQ9alIKWlBKS2WUDjHaCXOlFktTn0tYLJ1bj
	 bgdVGN2d2l3RwTSjb5cwrvjEbBZNBZAKbRa4AYiVlbWotUdfkj+pcAexKehpOoUdWDw1W
	 aBS8Uo4R+Mp29Tg0Rw3NFOLJqTZchuEZ2vlY2jhFZfRuOHZnyifp/fSkJHLzbOnhEcg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQQHMsru;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796818282;
	bh=M8w1rHorTkeUzOnQ2OMw7bN7Ig9qu5elA4GwGZFQds0=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=wHAwq4I0KV/tQok1kgA9I/U9Jh2agRgsDKtUhpZawRVDusThQ8+aJZdtTgJ9+17DV
	 6mNDM35k/WDlRIcu/TIaauJ+C2cmwIACxrd9Dc4hJh1HawQL6HTbBLMxGrLCtvNkmY
	 XnLDmCHvMfsgjZSVdhzrK7XEIv+fKB0z66x0deKNjDs9lfUntkN4Sps7xHJ+SSdw2p
	 y0D+8lNg9avCGSasw1EETIzoKGe9gXcU3gGMh5yHHYKIcd70QHawPcot85FLlgun8l
	 ULRY6XqbUGlT/p9yvC/Y1vnTCdE4/P3vjZAl2nILWOKCmQqudg1048fihhN2nxruvK
	 TcBhVZC/N0s+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D89BE404D0;
	Wed,  9 Dec 2026 12:11:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9A21C372
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 806B040433
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WlqwYUnvBXAS for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 12:11:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0314E403F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=GQQHMsru
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0314E403F5
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A5E8661F01;
 Wed,  9 Dec 2026 12:11:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 432F11F00A04;
 Wed,  9 Dec 2026 12:11:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796818277;
 bh=M8w1rHorTkeUzOnQ2OMw7bN7Ig9qu5elA4GwGZFQds0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GQQHMsruiPEj2Uvfuyn1h4n2ksNqHSo6CsBCp3PjZ17kbrC0tZ2+v8dmfb309P04S
 uMWE9hUtS6cS39WRqdfNwKd7xxV3UWQ0oRsrHhxKkG61RqmI4Wy01a/j4tiwypAUbZ
 OG71P7D0/GBHirRsuk+jyxXVElhuN/FLl+3bt5yDlSTzbxPz8xOB/a+CoTTn2rCI2j
 eOT9zSrg2F9YBRJdUT1U1DeEmt9s+i5+xu9JEWSTvTPHewfOQ+D48vanIXjZNKM1qP
 ZrrE3wv6NNIKbOUgTpKUWkHfKysV5bPro+WMtvl+gGeUFJJhZSnXAkV1NmbPMrPexD
 2Lpc2RCzKj4VQ==
Message-ID: <sashiko-outbox-258692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 04/11] ice: add USO support for AF_XDP
 zero-copy
To: "Magnus Karlsson" <magnus.karlsson@intel.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261208120959.1194255-5-magnus.karlsson@intel.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-5-magnus.karlsson@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 12:11:16 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] ice: ring mismatch frees active USO slots and panics in
  ice_xsk_uso_slot()
- [High] ice: UAF and divide-by-zero in USO slots when
  ice_xdp_locking_key is set
- [Medium] ice: USO slots allocated on shared XDP ring when
  num_q_vectors < num_rxq
- [Medium] ice: chunk_size check demotes non-USO Tx and cleanup off fast
  paths
- [Medium] ice: ice_xmit_zc() budget division causes batch collapse and
  early NAPI exit
- [Low] ice: ice_xsk_pool_disable() retains USO header slots while VSI
  is down
- [Low] ice: ice_xsk_pool_disable() retains USO header slots when down
- [Low] ice: misaligned odd USO header slots in ice_xsk_cfg_uso_slots()
--

commit e93c7fcd0e3a1fd320abaee1a2a6b401e52e41ff
Author: Magnus Karlsson <magnus.karlsson@intel.com>

ice: add USO support for AF_XDP zero-copy

This commit adds UDP Segmentation Offload (USO) support for AF_XDP
zero-copy in the ice driver by allocating per-ring DMA-mapped header
slots, adding a per-packet metadata transmit path, and advertising
tmo_supports_uso on the PF netdev.

> diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/=
intel/ice/ice.h
> index 432da05c48c08..e19929b37e110 100644
> --- a/drivers/net/ethernet/intel/ice/ice.h
> +++ b/drivers/net/ethernet/intel/ice/ice.h
> @@ -833,16 +833,24 @@ static inline void ice_rx_xsk_pool(struct ice_rx_ri=
ng *ring)
>   * carries a pointer to one of these XDP rings for its own purposes, suc=
h as
>   * handling XDP_TX action, therefore we can piggyback here on the
>   * rx_ring->xdp_ring assignment that was done during XDP rings initializ=
ation.
> + * The ring must be stopped, as its USO header slots are matched to the =
pool.
> + * If they cannot be allocated, the ring keeps the pool without USO.
>   */
>  static inline void ice_tx_xsk_pool(struct ice_vsi *vsi, u16 qid)
>  {
> +	struct xsk_buff_pool *pool;
>  	struct ice_tx_ring *ring;
> =20
>  	ring =3D vsi->rx_rings[qid]->xdp_ring;
>  	if (!ring)
>  		return;
> =20
> -	WRITE_ONCE(ring->xsk_pool, ice_get_xp_from_qid(vsi, qid));
> +	pool =3D ice_get_xp_from_qid(vsi, qid);
> +	if (ice_xsk_cfg_uso_slots(ring, pool))
> +		netdev_warn(vsi->netdev,
> +			    "Failed to allocate USO header buffers, USO requests on queue %u =
are ignored\n",
> +			    qid);
> +	WRITE_ONCE(ring->xsk_pool, pool);
>  }

[Severity: High]
Can ice_tx_xsk_pool() free USO header slots on a ring that ice_qp_dis()
never stopped or cleaned?

When vsi->num_q_vectors < vsi->num_xdp_txq (for example when default RSS
queues are below num_possible_cpus() or after ethtool -L),
ice_map_xdp_rings() prepends multiple XDP rings onto each
q_vector->tx.tx_ring, so vsi->rx_rings[qid]->xdp_ring differs from
vsi->xdp_rings[qid].  On AF_XDP socket close while the interface is up,
ice_qp_dis() and ice_qp_clean_rings() stop and clean vsi->xdp_rings[qid]:

drivers/net/ethernet/intel/ice/ice_base.c:ice_qp_dis() {
	...
	if (vsi->xdp_rings) {
		struct ice_tx_ring *xdp_ring =3D vsi->xdp_rings[q_idx];

		memset(&txq_meta, 0, sizeof(txq_meta));
		ice_fill_txq_meta(vsi, xdp_ring, &txq_meta);
		err =3D ice_vsi_stop_tx_ring(vsi, ICE_NO_RESET, 0, xdp_ring,
					   &txq_meta);
	...
}

ice_qp_ena() then calls ice_tx_xsk_pool(vsi, qid) ->
ice_xsk_cfg_uso_slots(ring, NULL) -> ice_xsk_free_uso_slots(ring) on
vsi->rx_rings[qid]->xdp_ring.  That calls dma_free_noncoherent() while
hardware still owns in-flight descriptors on that ring (DMA
use-after-free) and zeroes xsk_uso_pages and xsk_uso_slots_per_page while
xsk_uso_active > 0 and ICE_TX_BUF_XSK_USO entries remain in tx_buf[].

When Tx cleanup later runs on that ring (for instance after a non-USO
socket binds or on ice_down()), ice_clean_xsk_buf() calls
ice_xsk_uso_slot(), dividing by zero on xsk_uso_slots_per_page and
dereferencing NULL xsk_uso_pages.

> diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ether=
net/intel/ice/ice_xsk.c
> index 0c1ce3e86a45b..7d4a09c6da7ce 100644
> --- a/drivers/net/ethernet/intel/ice/ice_xsk.c
> +++ b/drivers/net/ethernet/intel/ice/ice_xsk.c

[ ... ]

> @@ -133,6 +134,24 @@ static int ice_xsk_pool_disable(struct ice_vsi *vsi,=
 u16 qid)
>  	return 0;
>  }

[Severity: Low]
Should ice_xsk_pool_disable() release the USO header slots when the VSI is
down?

When ICE_VSI_DOWN is set and vsi->xdp_rings is present,
ice_xsk_pool_setup() skips ice_qp_ena(), so ice_tx_xsk_pool() never runs
on pool disable and the DMA-mapped xsk_uso_pages remain allocated until
the interface is brought up, XDP is detached, or the VSI is torn down.

[ ... ]

> +	xdp_ring =3D vsi->xdp_rings ? vsi->rx_rings[qid]->xdp_ring : NULL;
> +	if (xdp_ring) {
> +		err =3D ice_xsk_cfg_uso_slots(xdp_ring, pool);
> +		if (err)
> +			return err;
> +	}
> +
> +	err =3D xsk_pool_dma_map(pool, ice_pf_to_dev(vsi->back), ICE_RX_DMA_ATT=
R);
> +	if (err && xdp_ring)
> +		ice_xsk_cfg_uso_slots(xdp_ring, NULL);
> +	return err;
> +}

[Severity: Low]
Is this allocation in ice_xsk_pool_enable() unpaired with
ice_xsk_pool_disable() when the interface is administratively down?

ice_xsk_pool_enable() allocates xsk_uso_pages whenever vsi->xdp_rings
exists (even while ICE_VSI_DOWN is set), whereas unbinding the socket
while down skips ice_qp_ena() -> ice_tx_xsk_pool(), leaving up to about
1 MiB per queue of DMA-mapped pages pinned on idle XDP rings until link up
or XDP detach.  Freeing the slots in ice_xsk_pool_disable() when xdp_ring
is non-NULL would match ice_xsk_pool_enable().

[ ... ]

> +int ice_xsk_cfg_uso_slots(struct ice_tx_ring *ring, struct xsk_buff_pool=
 *pool)
> +{
> +	u32 stride =3D ALIGN(NET_IP_ALIGN + XSK_TX_USO_MAX_HEADER,
> +			   dma_get_cache_alignment());

[Severity: Low]
Does this stride calculation misalign IP headers on odd USO header slots
when NET_IP_ALIGN is 2 and dma_get_cache_alignment() returns 1?

On architectures without ARCH_HAS_DMA_MINALIGN that keep NET_IP_ALIGN =3D=
=3D 2
(such as sparc64, s390, and alpha), stride evaluates to 258 (2 mod 4).
Odd slots in ice_xsk_uso_slot() then place page->addr + slot_offset +
NET_IP_ALIGN at 0 mod 4, putting the IP header after ETH_HLEN at 2 mod 4
and causing misaligned struct iphdr/ipv6hdr accesses in
xsk_tx_uso_validate() and xsk_tx_uso_prepare_headers() (triggering
CONFIG_UBSAN_ALIGNMENT warnings or unaligned traps).  Aligning stride to
at least 4 bytes preserves the 4-byte IP header alignment.

[ ... ]

> +	if (!pool || !pool->tx_uso_supported ||
> +	    ring->vsi->num_xdp_txq < num_possible_cpus() ||
> +	    !ice_xsk_uso_ring_fits(ring->vsi, ring->count, pool)) {
> +		ice_xsk_free_uso_slots(ring);
> +		return 0;
> +	}

[Severity: Medium]
Can USO header slots still be allocated on a shared XDP ring when
vsi->num_q_vectors < vsi->num_rxq?

If MSI-X vector allocation partially fails in ice_vsi_alloc_q_vectors(),
vsi->num_q_vectors is shrunk below vsi->num_rxq while vsi->num_xdp_txq
still equals num_possible_cpus().  ice_vsi_map_rings_to_vectors() then
maps multiple Rx rings onto the same q_vector, and ice_xdp_ring_from_qid()
returns the same first XDP ring on q_vector->tx for each of them.

Unbinding or binding a non-USO pool on a sibling queue sharing that
q_vector then calls ice_xsk_cfg_uso_slots() and frees xsk_uso_pages out
from under the active queue, risking header slot corruption and DMA
use-after-free.

[Severity: High]
Can ice_xsk_free_uso_slots() race with a live NAPI poll on another
q_vector when ice_xdp_locking_key is enabled?

ice_xdp_locking_key is module-global, so attaching XDP to any subfunction
(which has num_xdp_txq =3D=3D 1) enables it for all VSIs.  On a PF with
vsi->num_xdp_txq =3D=3D num_possible_cpus() and vsi->num_rxq <
vsi->num_xdp_txq (for instance after ethtool -L), ice_xsk_cfg_uso_slots()
still allocates USO slots, while ice_xdp_ring_from_qid(vsi, qid) returns
vsi->xdp_rings[qid] instead of an XDP ring on rx_rings[qid]->q_vector.
Because ice_map_xdp_rings() spreads XDP rings across q_vectors,
xdp_rings[1] can be polled by q_vectors[0] while rx_rings[1] belongs to
q_vectors[1]:

CPU0                              CPU1
ice_xsk_pool_setup(vsi, NULL, 1)
  ice_qp_dis(vsi, 1)
    /* disables q_vectors[1] */
                                  q_vectors[0]->napi
                                    ice_napi_poll()
                                      ice_xmit_zc(xdp_rings[1], ...)
                                        ice_xmit_zc_metadata()
  ice_qp_ena(vsi, 1)
    ice_tx_xsk_pool(vsi, 1)
      ice_xsk_free_uso_slots(...)
        dma_free_noncoherent(...)
        kfree(xsk_uso_pages)
        xsk_uso_slots_per_page =3D 0
                                          ice_xsk_uso_slot()
                                            <-- divide-by-zero / UAF

Checking static_key_enabled(&ice_xdp_locking_key) in
ice_xsk_cfg_uso_slots() would avoid enabling USO slots when XDP ring
lookup uses the locked path.

[ ... ]

> +static bool ice_xsk_needs_metadata_path(const struct xsk_buff_pool *pool,
> +					const struct xdp_desc *descs, u32 nr)
> +{
> +	u32 i;
> +
> +	if (unlikely(pool->chunk_size > ICE_MAX_DATA_PER_TXD_ALIGNED))
> +		return true;
> +	for (i =3D 0; i < nr; i++)
> +		if (descs[i].options & XDP_TX_METADATA)
> +			return true;
> +	return false;
> +}

[Severity: Medium]
Does checking pool->chunk_size here instead of descs[i].len inside the
loop force ordinary non-USO traffic off both the batched Tx fast path and
the O(1) completion fast path?

On 64 KiB-page architectures where a metadata-enabled pool uses chunks
larger than ICE_MAX_DATA_PER_TXD_ALIGNED (12288 bytes), every batch of
ordinary non-USO frames (options =3D=3D 0, len <=3D 1500) is sent through
ice_xmit_zc_metadata().  In addition to losing ice_fill_tx_hw_ring(),
ice_xsk_xmit_descs() marks the last descriptor of every non-USO packet as
ICE_TX_BUF_XSK_DROP and increments xsk_uso_active, permanently bypassing
the O(1) completion shortcut in ice_clean_xdp_irq_zc().

[ ... ]

> +	/* Reserve worst-case descriptors for each potential USO packet. */
> +	if (xdp_ring->xsk_uso_pages)
> +		cost =3D ice_xsk_uso_desc_cost(xsk_pool);
> +	budget =3D min_t(u32, ICE_DESC_UNUSED(xdp_ring) / cost,
> +		       ICE_RING_QUARTER(xdp_ring));
> =20
>  	nb_pkts =3D xsk_tx_peek_release_desc_batch(xsk_pool, budget);
>  	if (!nb_pkts)
>  		return true;
> =20
> -	if (xdp_ring->next_to_use + nb_pkts >=3D xdp_ring->count) {
> -		nb_processed =3D xdp_ring->count - xdp_ring->next_to_use;
> -		ice_fill_tx_hw_ring(xdp_ring, xsk_pool, descs, nb_processed,
> -				    &total_bytes);
> -		xdp_ring->next_to_use =3D 0;
> -	}
> +	if (xdp_ring->xsk_uso_pages &&
> +	    ice_xsk_needs_metadata_path(xsk_pool, descs, nb_pkts)) {
> +		pkts =3D ice_xmit_zc_metadata(xdp_ring, xsk_pool, nb_pkts,
> +					    &total_bytes);
> +	} else {
> +		if (xdp_ring->next_to_use + nb_pkts >=3D xdp_ring->count) {
> +			nb_processed =3D xdp_ring->count - xdp_ring->next_to_use;
> +			ice_fill_tx_hw_ring(xdp_ring, xsk_pool, descs, nb_processed,
> +					    &total_bytes);
> +			xdp_ring->next_to_use =3D 0;
> +		}
> =20
> -	ice_fill_tx_hw_ring(xdp_ring, xsk_pool, &descs[nb_processed],
> -			    nb_pkts - nb_processed, &total_bytes);
> +		ice_fill_tx_hw_ring(xdp_ring, xsk_pool, &descs[nb_processed],
> +				    nb_pkts - nb_processed, &total_bytes);
> +		pkts =3D nb_pkts;
> +	}
> =20
> -	ice_set_rs_bit(xdp_ring);
> -	ice_xdp_ring_update_tail(xdp_ring);
> -	ice_update_tx_ring_stats(xdp_ring, nb_pkts, total_bytes);
> +	/* Metadata packets may all have been dropped. */
> +	if (pkts) {
> +		ice_set_rs_bit(xdp_ring);
> +		ice_xdp_ring_update_tail(xdp_ring);
> +		ice_update_tx_ring_stats(xdp_ring, pkts, total_bytes);
> +	}
> =20
>  	if (xsk_uses_need_wakeup(xsk_pool))
>  		xsk_set_tx_need_wakeup(xsk_pool);
> =20
>  	return nb_pkts < budget;
>  }

[Severity: Medium]
Does dividing ICE_DESC_UNUSED(xdp_ring) by worst-case cost cause premature
NAPI exit on multi-segment USO packets?

On a default 256-entry ring with 4 KiB chunks (cost =3D=3D 3) and 8-segment
USO packets (10 HW descriptors each), poll 1 peeks 64 descriptors (leaving
175 unused) and poll 2 computes budget =3D min(175 / 3, 64) =3D 58.  Because
xskq_cons_read_desc_batch() rewinds partial trailing packets and
xsk_tx_peek_release_desc_batch() drops budget_limited, it returns
nb_pkts =3D 56 < 58; ice_xmit_zc() then returns true, causing
ice_napi_poll() to complete NAPI and re-enable interrupts with packets
still queued and about 41% of the Tx ring unused.

When actual descriptors per packet are smaller than cost (such as
1-descriptor non-USO traffic on a USO-capable pool), dividing
ICE_DESC_UNUSED(xdp_ring) by cost also shrinks batch sizes geometrically
(15 MMIO tail writes instead of 4 to fill a 512-entry ring), repeatedly
advancing last_rs in ice_clean_xdp_irq_zc() past earlier completed batches
and delaying descriptor reclamation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208120959.1194=
255-1-magnus.karlsson@intel.com?part=3D4
