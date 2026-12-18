Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED3A606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=935HZ6Y9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aX+ikSi8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 77F9682348;
	Fri, 18 Dec 2026 14:30:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jw1jrTg8DNEb; Fri, 18 Dec 2026 14:30:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4D4A18234A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797604233;
	b=iz//2DjDVPt70K16DFnH/aoq47oujcz7YJuU9GJg9XIbDYtCyPo/tpL8/Fe6GrWb2xoe
	 KKxTaArA3u+tB5G9j+1bkoeCLKgxhMTnN9SxBfZ+tmTI3ndEEuoCTBUmp6JQX8M2ls7I4
	 2/O3cTO5Nj+fWTRIOysjU6Clr5hfKCPd8sOMKHSdwjntkJr9/xX+tjl5oeBwUgAf8ICmr
	 4zZZ2JimpRzJxqu50wgwjw7XDrW8KQtbN95j6bQ212MpIajQGA5G0Qb50t1bz1GNHGrz9
	 90f5UP8wJkq0Cv+C64uijohkKKdGm7cbAWW3Xhqfo1QVZwEozwaViI9OBuFCoYyPvGA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797604233;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=0H5K2WVaGyPGWLuxD4YrSfGp49fyNLdvQ/ffNR2WTJE=;
	b=szrdO3nAXEa+xHqC50ElYw9+TvDl5DzSLCwrgpQiZUgI6+mrN9JrmS5FQUIIYpWl/64I
	 hpcfu4KrWCt3sBzfRsaiJbtS9J2Kjqvn0T+9t4zVWB8I7ZPGhvxSApc6EPX01B3LHApR/
	 jhd6ns5hioccu6bd6DGh/qFNtudzGsEXI4k4WYi0rlweazq8whALWYfJaZ1WEFgU/+hEw
	 5A1qIVDoXbmtfhAQBCQrIqu9pvDvI+K64AVDP99Dnqvxlvgtxg/iMwQM3+Mx02LsizUQK
	 948Le57nTS4t9LT90ekpDKEi/bzhFt5wdLojGu/E8Ih1ecudddC+NODO90DdHGc7sMg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797604233;
	bh=0H5K2WVaGyPGWLuxD4YrSfGp49fyNLdvQ/ffNR2WTJE=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=935HZ6Y9zZQcDtkZIgHiSDY9O7WPDeLYdGoXijKg0p2a0xzHwGhkbJ8jUcN5lBwX3
	 ps78ytpmaFxy3zXMSiq+frh2xLy4/E7X4IAaN6xRfWpGJAcZROYe0sztW/PyWo3Ijg
	 LfUyugi2B5qk9Fnq7y7H0Wflm6LZCl7pL5/xghCRWK9RUd2KwhFq4Dc08ZmtqG2N1k
	 Q6RlsHdKbgbcaUc7TOyKjAeFLuf4xPr0do7sBrH23cUVVn3rK6zxig5W1+gms+TLm2
	 zqv0n2a9yaslVyQ8mwn/ytcgN1sySdJXlWaNE4rWDxQTTTaOJeVSRSX99oRAtMlfNQ
	 F8FU01XQFzuJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4D4A18234A;
	Fri, 18 Dec 2026 14:30:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C513A169
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:30:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B5E4540662
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:30:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qs5Hnay76NGT for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:30:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D33F8402F5
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=aX+ikSi8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D33F8402F5
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:30:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A883143B40;
 Fri, 18 Dec 2026 14:30:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AF8D1F000DD;
 Fri, 18 Dec 2026 14:30:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797604228;
 bh=0H5K2WVaGyPGWLuxD4YrSfGp49fyNLdvQ/ffNR2WTJE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=aX+ikSi8aCfsJByRvurSPJtC95vNUi33bKNEmpzMuluKXZDvnooSKiBE8ktMDVrjy
 jRzexKoZWecV7BbipDbBXxGHJ+/lpi3sEKYEKh+FN5/EddwCEJY+U/plbTNH+cHl6C
 ofAj9Hrewwl33ekrLi9dFWfRoDUd+8LQzp0Sbx4inFZSdFqoVn5o5S6irlDfXMnoJd
 KY942JWix2U18SugibDq2aP0rPdATPsPeos8x/ozNXHBOiApiLYSiEjwEZ+niKqgFy
 zUh/yYqfngZgMa5UDdyPTwE2hOM4MTxQMfG0z0QBfwAbKpvlJWnYd/iAkWC8iceDka
 NDvQki4pZkqlw==
Message-ID: <sashiko-outbox-277933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v7 13/13] ice: use ACL for ntuple rules that
 conflict with FDir
To: "Marcin Szycik" <marcin.szycik@linux.intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261218140021.20529-14-marcin.szycik@linux.intel.com>
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
 <20261218140021.20529-14-marcin.szycik@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:30:28 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ice: aRFS active filter counter underflow in
  ice_arfs_del_flow_rules()
- [Medium] ice: devm_kfree() inside arfs_lock in
  ice_arfs_flush_fltrs_by_flow_type()
- [Medium] ice: ice_set_channels() skips active filter check when FDir
  is off
- [Medium] ice: TOCTOU race between ice_fdir_has_input_set_conflict()
  and aRFS sync
- [Medium] ice: orphaned ACL profile seg blocks new input sets after
  failed delete
- [Medium] ice: synchronous aRFS flush stalls rtnl_lock() and
  ice_service_task()
--

commit 00641431f612af2efb74e9e97867007a7595e78e
Author: Lukasz Czapnik <lukasz.czapnik@intel.com>

ice: use ACL for ntuple rules that conflict with FDir

This commit offloads full-mask IPv4 ntuple filters to the ACL block when
their input set conflicts with Flow Director or when Flow Director is
disabled.  It also suspends aRFS and flushes existing aRFS entries for a
flow type while an ACL rule of that type is active.

> diff --git a/drivers/net/ethernet/intel/ice/ice_arfs.c b/drivers/net/ethe=
rnet/intel/ice/ice_arfs.c
> index 2c7d211ab779b..12bff153d747e 100644
> --- a/drivers/net/ethernet/intel/ice/ice_arfs.c
> +++ b/drivers/net/ethernet/intel/ice/ice_arfs.c
> @@ -118,17 +125,24 @@ ice_arfs_del_flow_rules(struct ice_vsi *vsi, struct=
 hlist_head *del_list_head)
> =20
>  		result =3D ice_fdir_write_fltr(vsi->back, &e->fltr_info, false,
>  					     false);
> -		if (!result)
> -			ice_arfs_update_active_fltr_cntrs(vsi, e, false);
> -		else
> +		if (!result) {
> +			if (e->fltr_state !=3D ICE_ARFS_INACTIVE)
> +				ice_arfs_update_active_fltr_cntrs(vsi, e,
> +								  false);
> +			e->in_hw =3D false;
> +		} else {
> +			failed++;
>  			dev_dbg(dev, "Unable to delete aRFS entry, err %d fltr_state %d fltr_=
id %d flow_id %d Q %d\n",
>  				result, e->fltr_state, e->fltr_info.fltr_id,
>  				e->flow_id, e->fltr_info.q_index);
> +		}

[Severity: Medium]
Can this guard underflow the counters in vsi->arfs_fltr_cntrs below zero
after a failed re-steer?

When ice_rx_flow_steer() re-steers an active entry, it sets fltr_state to
ICE_ARFS_INACTIVE and decrements active_*_cnt while e->in_hw stays true.
On the next sync, ice_arfs_update_flow_rules() eagerly sets fltr_state back
to ICE_ARFS_ACTIVE before ice_arfs_add_flow_rules() runs.  If
ice_fdir_write_fltr() fails there, active_*_cnt is not incremented, yet
e->fltr_state is ICE_ARFS_ACTIVE and e->in_hw is still true.  When
ice_arfs_flush_fltrs_by_flow_type() or flow expiration then deletes the old
rule from hardware, the fltr_state check passes and decrements active_*_cnt
a second time to -1.

Because ice_is_arfs_using_perfect_flow() checks atomic_read() > 0, it will
return false while other aRFS rules remain in hardware, allowing ethtool
ntuple rules to overwrite or remove the 4-tuple Flow Director profile under
them.  Conversely, if deletion fails for a re-steered or failed-reprogram
entry with e->in_hw set, the entry is freed while its old Flow Director rule
stays in hardware with active_*_cnt at 0, leaving the input set unlocked.

Tracking whether the entry is currently counted in arfs_fltr_cntrs with a
separate boolean (or updating the counter only when in_hw transitions) would
keep the count in sync with hardware.

[ ... ]

> @@ -289,6 +312,100 @@ void ice_sync_arfs_fltrs(struct ice_pf *pf)

[ ... ]

> +	spin_lock_bh(&vsi->arfs_lock);
> +	for (i =3D 0; i < ICE_MAX_ARFS_LIST; i++) {
> +		struct ice_arfs_entry *e;
> +		struct hlist_node *n;
> +
> +		hlist_for_each_entry_safe(e, n, &vsi->arfs_fltr_list[i],
> +					  list_entry) {
> +			if (e->fltr_info.flow_type !=3D flow_type)
> +				continue;
> +
> +			hlist_del(&e->list_entry);
> +			if (e->in_hw)
> +				hlist_add_head(&e->list_entry, &tmp_del_list);
> +			else
> +				devm_kfree(ice_pf_to_dev(vsi->back), e);
> +		}
> +	}
> +	spin_unlock_bh(&vsi->arfs_lock);

[Severity: Medium]
Should the devm_kfree() calls for !e->in_hw entries be moved outside
vsi->arfs_lock?

Each aRFS entry is allocated via devm_kzalloc_obj() on the PF PCI device, so
every devm_kfree() takes dev->devres_lock with IRQs disabled and linearly
scans dev->devres_head.  Doing that across all 1024 buckets under one
spin_lock_bh(&vsi->arfs_lock) hold becomes O(K * M) when many aRFS entries
are pending or failed to program, stalling ice_rx_flow_steer() on all CPUs
(even for other flow types) and contending on dev->devres_lock with
ice_clean_ctrl_tx_irq().

Moving !e->in_hw entries onto a local hlist_head under vsi->arfs_lock and
freeing them after spin_unlock_bh() avoids holding the spinlock across the
devres scans.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/driver=
s/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> index dd2c5f851da75..c616a89367a8c 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> @@ -1527,6 +1527,149 @@ ice_set_fdir_vlan_seg(struct ice_flow_seg_info *s=
eg,

[ ... ]

> +	/* FDir teardown frees fdir_seg under fdir_fltr_lock */
> +	mutex_lock(&hw->fdir_fltr_lock);
> +
> +	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags)) {
> +		*conflict =3D true;
> +		goto unlock;
> +	}

[Severity: Medium]
With full-mask IPv4 filters now routed to ACL when ICE_FLAG_FD_ENA is clear,
does ice_set_channels() still block channel changes while ACL filters are
active?

drivers/net/ethernet/intel/ice/ice_ethtool.c:ice_set_channels() {
	...
	if (test_bit(ICE_FLAG_FD_ENA, pf->flags) &&
	    pf->hw.ntuple_active_fltr_cnt) {
		netdev_err(dev, "Cannot set channels when Flow Director filters are activ=
e\n");
		return -EOPNOTSUPP;
	}
	...
}

When ICE_FLAG_FD_ENA is clear and ACL is enabled, ice_set_channels() skips
the ntuple_active_fltr_cnt check and rebuilds the PF VSI via
ice_vsi_recfg_qs().  Shrinking Rx queues then leaves live ACL TCAM entries
steering matching packets to disabled queue indices, silently dropping them.

[ ... ]

> +	/* A profile with no ethtool FDir filters (fdir_fltr_cnt =3D=3D 0) may
> +	 * still be locked by aRFS perfect (4-tuple) filters, which keep their
> +	 * own active counters separate from fdir_fltr_cnt.
> +	 */
> +	if (!old_seg || (hw->fdir_fltr_cnt[flow] =3D=3D 0 &&
> +			 !ice_is_arfs_using_perfect_flow(hw, flow)))
> +		goto unlock;
> +
> +	/* Compare the test segment with the existing segment */
> +	if (memcmp(old_seg, test_seg, sizeof(*test_seg)) !=3D 0)
> +		*conflict =3D true;
> +
> +unlock:
> +	mutex_unlock(&hw->fdir_fltr_lock);

[Severity: Medium]
Is there a TOCTOU race between this conflict check and ice_sync_arfs_fltrs()
activating an aRFS flow?

ice_fdir_has_input_set_conflict() checks ice_is_arfs_using_perfect_flow()
without holding pf->arfs_sync_lock and drops hw->fdir_fltr_lock before
ice_add_ntuple_ethtool() commits to the Flow Director path:

CPU0                              CPU1
ice_add_ntuple_ethtool()          ice_service_task()
  ice_fdir_has_input_set_conflict()
    lock(&hw->fdir_fltr_lock)
    active_tcpv4_cnt =3D=3D 0
    unlock(&hw->fdir_fltr_lock)
                                    ice_sync_arfs_fltrs()
                                      lock(&pf->arfs_sync_lock)
                                      ice_fdir_write_fltr(..., true, false)
                                      active_tcpv4_cnt =3D 1
                                      unlock(&pf->arfs_sync_lock)
  lock(&hw->fdir_fltr_lock)
  ice_cfg_fdir_xtrct_seq()
    ice_fdir_set_hw_fltr_rule()
      active_tcpv4_cnt > 0  <-- returns -EINVAL instead of ACL fallback

A rule that should have fallen back to ACL then fails with -EINVAL.
Conversely, if CPU1 is mid-add before incrementing active_*_cnt,
ice_fdir_set_hw_fltr_rule() can pass the check and call ice_fdir_rem_flow()
while the 4-tuple aRFS entry is being written to hardware.

Dropping hw->fdir_fltr_lock here also leaves a window for a concurrent
ice_unload() -> ice_deinit_fdir() to clear ICE_FLAG_FD_ENA before
ice_add_ntuple_ethtool() re-acquires the lock, failing with -EOPNOTSUPP.

[ ... ]

> @@ -2064,14 +2174,23 @@ __ice_ntuple_update_list_entry(struct ice_pf *pf,=
 struct ice_ntuple_fltr *input,
>  			if (!input || !input->acl_fltr) {
>  				err =3D ice_del_acl_ethtool(hw, old_fltr);
> -				if (err)
> +				if (err && !input)
>  					return err;
> +				if (err && err !=3D -ENOENT) {
> +					dev_warn(ice_pf_to_dev(pf),
> +						 "Failed to remove replaced ACL entry for location %d\n",
> +						 fltr_idx);
> +					acl_del_failed =3D true;
> +				}
>  			}
>  		} else {
>  			/* FD filter */
> @@ -2086,16 +2205,18 @@ __ice_ntuple_update_list_entry(struct ice_pf *pf,=
 struct ice_ntuple_fltr *input,
> -		else if (old_fltr->acl_fltr &&
> +		else if (old_fltr->acl_fltr && !acl_del_failed &&
>  			 (!input || !input->acl_fltr) &&
>  			 !hw->acl_fltr_cnt[old_fltr->flow_type])
>  			ice_acl_rem_flow(hw, old_fltr->flow_type);

[Severity: Medium]
Does skipping ice_acl_rem_flow() when acl_del_failed is set leave an
orphaned hw_prof->seg that blocks later ACL input sets for that flow type?

When replacing the last ACL filter of a flow type with a Flow Director
filter, a non-ENOENT error from ice_del_acl_ethtool() drops
hw->acl_fltr_cnt[flow] to 0 and frees old_fltr while leaving
hw->acl_prof[flow]->seg non-NULL.  Later, adding an ACL filter of that flow
type with a different input set calls ice_acl_prof_add_ethtool(), which
returns -EINVAL whenever hw_prof->seg is non-NULL and differs, without
checking whether hw->acl_fltr_cnt[fltr_type] is zero to retry
ice_acl_rem_flow().

All different-input-set ACL filters for that flow type then remain rejected
(and stale entry removal is never retried) until NTUPLE is toggled, the
device resets, or a filter with the old input set is added and deleted.

[ ... ]

> @@ -2108,7 +2229,21 @@ __ice_ntuple_update_list_entry(struct ice_pf *pf, =
struct ice_ntuple_fltr *input,
>  	ice_fdir_list_add_fltr(hw, input);
>  	/* update sb-filters count, specific to ring->channel */
>  	ice_update_per_q_fltr(vsi, input->orig_q_index, true);
> +	/* Checked after old_fltr's counters were dropped above: an in-place
> +	 * update of the only ACL rule of this flow type briefly published a
> +	 * zero count, during which aRFS may have added an entry.
> +	 */
> +	first_acl =3D input->acl_fltr && !hw->acl_fltr_cnt[input->flow_type];
> +	/* Publish the count before flushing: from now on
> +	 * ice_arfs_is_perfect_flow_set() blocks this flow type, and the
> +	 * flush taking arfs_lock below orders this update before aRFS's
> +	 * locked re-check in ice_rx_flow_steer(). Entries added before that
> +	 * would otherwise keep overriding this ACL rule's queue action, so
> +	 * flush them.
> +	 */
>  	ice_ntuple_update_cntrs(hw, input, true);
> +	if (first_acl)
> +		ice_arfs_flush_fltrs_by_flow_type(pf, input->flow_type);
>  	return 0;

[Severity: Medium]
Can this synchronous aRFS flush stall rtnl_lock() and ice_service_task() for
seconds?

Because ice does not opt into netdev_need_ops_lock(), __dev_ethtool() holds
global rtnl_lock() across ice_add_ntuple_ethtool() ->
ice_acl_add_rule_ethtool() -> __ice_ntuple_update_list_entry() ->
ice_arfs_flush_fltrs_by_flow_type().  This runs both when adding the first
ACL rule of a flow type and on every in-place update of a sole ACL rule.

Inside ice_arfs_flush_fltrs_by_flow_type(), the caller waits on
pf->arfs_sync_lock against ice_service_task() and then synchronously deletes
up to 16384 in-hardware aRFS rules in ice_arfs_del_flow_rules().  Each rule
uses two descriptors of the 256-descriptor control Tx ring and can sleep via
msleep_interruptible(1) up to 10 times in ice_prgm_fdir_fltr() when the ring
fills, on top of O(M) devm_kfree() scans for frag_pkt and the entry.

Under thousands of active aRFS flows, this stalls host-wide networking
configuration on rtnl_lock() and blocks ice_service_task() on
pf->arfs_sync_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218140021.2052=
9-1-marcin.szycik@linux.intel.com?part=3D13
