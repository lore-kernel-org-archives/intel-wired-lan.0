Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A712606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 19:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FvYvLZKv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1Ej5Hah
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4CB5760DA3;
	Tue, 15 Dec 2026 19:45:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yjs6lLG9IAEv; Tue, 15 Dec 2026 19:45:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E790A60D94
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797363918;
	b=o2irU1x/7jJpNa6n3Z2bl6AcIJTgMZfglf6lLouwOyT7Es7Zn9UPmyITXP6FM7M/f00T
	 l+qnYPie0JS4O6Sg239X93eNm+gKApJNzY+V7CSc3CclTGlcb9Gi+HsFQI0qUjbbMTN2k
	 fVVFywXp72jcAqBi5emJUgkfnYXAf2h1zV8FrHN5QNMoOgdPrMjMzP1jZAqwVE9twQHhS
	 DG7i8OXoATipuNnjE90/Pi3SvnIP5XT3UhtUGBGZ3puZ9mAuovGFFHkjYwvzzBCKIqNRv
	 uU2O7k9rk6OEUiHM+nu8eIqNXfQLIlu7bDT0zOyhiqesfFA4ec+myA+FnLJv7DSJYlA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797363918;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=cm/tEMflvrIPCnzuvpZdXqFrCOxfMYWtr38qEj9O+YM=;
	b=M7DsU4HzlgtVp47rObOf6iKmyen+w9V4gF3lezBXu9Fh5ehN6ldEUinUY8cEMWMZo3A7
	 KZ5dmCISlMHT7sNwN6EFuf9TQlSzzonDbt/PXDdWyo5dX6MHH1t4pEg+n7md6Jce6kjZo
	 B+11j6tXzasuR4BLVfnqV+cRfFwaSuOBLbQDD6/rMdeDDkIYyrv6LKlexXvIwp8oZeD2+
	 6nh4Re+gqzH/OhvZEP5ef25jzZwNv2nuGkDZRr3SsSkfBJhP+MD/G4CKLdH42rM0FowsU
	 UgOBufo9bXiwMUv//Rst/i9uihYLwb/7OdtjDCQS16YXgNoVvdw42IqoufALpgie7eA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797363918;
	bh=cm/tEMflvrIPCnzuvpZdXqFrCOxfMYWtr38qEj9O+YM=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=FvYvLZKvgasCweTpskjOETM0oNmAWEHUwni6cVjmccWnajukZB0+7LfIN7+0ines1
	 UzWzKD86MryNKx6GmMhwWeI7ZZhgzW7filwP3HZP4gxR/pKIh44Ne8XlNqlCQi2MFi
	 SnAfE9y5GrsHJhjZA+z+h3vQjygAlLEC4eATHVBoyqPB/XiaoQ6CqMUkbZEmcsUCzU
	 w7UkEiNjkhfoCZE0aJeQxpXvlQHetJjpqooX7Q7qpOeqbTAcqVAvDYI73EsjevZWnA
	 z5DVdTbn2P4JxjJBuj4NNqdEffPvwtPEqfVrM9+EKHEFW2b5seYabwGOdwKD20woBc
	 OWYUSG859sN1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E790A60D94;
	Tue, 15 Dec 2026 19:45:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 92D251BF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:45:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7592E40E26
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:45:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YocwBKRJRr7P for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 19:45:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2590D40C1B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=n1Ej5Hah
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2590D40C1B
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:45:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D4ED5611C3;
 Tue, 15 Dec 2026 19:45:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 782E71F00936;
 Tue, 15 Dec 2026 19:45:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797363913;
 bh=cm/tEMflvrIPCnzuvpZdXqFrCOxfMYWtr38qEj9O+YM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=n1Ej5HahR2eXf2hr5j8A1Z72P4XisFSofaVfkoRwX1vej1ZDHKYTksiUWLHdmjKun
 Iqg+evr6mg9ep6a7MSunW7/C9JgaOc8/MQ5VH1oQpkVywdfOeYD5UJTT2j8RJwh8wy
 zyrn1Lhp+LzQYbbGJzi18PhCgdsv7f91jq7OyYceui6f2Ei+gATmsNz82jfaEJgOM7
 La4uT/B/QDbtFd72PJNDVVgQ/46AqVNsAwiSgmfVzpeYDS6tS0a6fLkt7TdehEPFDn
 4nP2jORQ9cFulXCHOmV5ULWZGNy9iWizDnpUTeBDV3gYzOHuZYIu0K1hga6GXw/wKP
 gmi7kgkmvxQoQ==
Message-ID: <sashiko-outbox-271369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v6 13/13] ice: use ACL for ntuple rules that
 conflict with FDir
To: "Marcin Szycik" <marcin.szycik@linux.intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261215191529.23032-14-marcin.szycik@linux.intel.com>
References: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
 <20261215191529.23032-14-marcin.szycik@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:45:13 +0000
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ice: aRFS active counter underflow and mismatch in
  ice_arfs_del_flow_rules()
- [Medium] ice: devm_kfree() inside arfs_lock in
  ice_arfs_flush_fltrs_by_flow_type()
- [Medium] ice: synchronous aRFS flush stalls rtnl_lock() and service
  task
- [Medium] ice: ice_set_channels() bypasses filter check when FDir is
  off and ACL is on
- [Medium] ice: orphaned ACL profile seg blocks new input sets after
  failed ACL delete
- [Medium] ice: TOCTOU race between ice_fdir_has_input_set_conflict()
  and aRFS sync
--

commit 6e0e046175f89ca1f8d29c015ae001125c59d35d
Author: Lukasz Czapnik <lukasz.czapnik@intel.com>

ice: use ACL for ntuple rules that conflict with FDir

This commit offloads full-mask IPv4 ntuple rules to the ACL block when
their input set conflicts with Flow Director or when Flow Director is
disabled.  It also suspends aRFS for flow types with active ACL rules and
flushes existing aRFS entries when the first ACL rule of a flow type is
added.

> diff --git a/drivers/net/ethernet/intel/ice/ice_arfs.c b/drivers/net/ethe=
rnet/intel/ice/ice_arfs.c
> index 2c7d211ab779b..d1aeb893a5ad6 100644
> --- a/drivers/net/ethernet/intel/ice/ice_arfs.c
> +++ b/drivers/net/ethernet/intel/ice/ice_arfs.c

[ ... ]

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
Can using e->fltr_state !=3D ICE_ARFS_INACTIVE as a proxy for whether an
entry is counted underflow vsi->arfs_fltr_cntrs?

When ice_rx_flow_steer() re-steers an active entry, it decrements the
active counter and sets fltr_state to ICE_ARFS_INACTIVE while in_hw stays
true.  On the next sync, ice_arfs_update_flow_rules() sets fltr_state back
to ICE_ARFS_ACTIVE before releasing arfs_lock; if ice_arfs_add_flow_rules()
then fails in ice_fdir_write_fltr(), the counter stays at 0 while
fltr_state is ICE_ARFS_ACTIVE and in_hw is still true.  A later successful
delete on flush or expiration then decrements the counter a second time
to -1, causing ice_is_arfs_using_perfect_flow() to return false while aRFS
rules are still active in hardware.

Similarly, if ice_arfs_flush_fltrs_by_flow_type() runs on a re-steered
ICE_ARFS_INACTIVE entry before the sync and ice_fdir_write_fltr() fails,
the entry is freed with the old rule still in hardware while its counter
is already 0, so the Flow Director input set is not kept locked.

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
Should the !e->in_hw entries be collected on a local list and freed after
releasing vsi->arfs_lock?

Every ice_arfs_entry is allocated with devm_kzalloc_obj(), so each
devm_kfree() takes dev->devres_lock and linearly scans dev->devres_head.
Calling it inside a single spin_lock_bh(&vsi->arfs_lock) loop across all
1024 buckets can stall softirq ice_rx_flow_steer() on all Rx CPUs and
contend on dev->devres_lock with the hardirq control-ring completion path
in ice_clean_ctrl_tx_irq().

> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/driver=
s/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> index e0e6085846255..103f633618054 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c

[ ... ]

> +	/* FDir teardown frees fdir_seg under fdir_fltr_lock */
> +	mutex_lock(&hw->fdir_fltr_lock);
> +
> +	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags)) {
> +		*conflict =3D true;
> +		goto unlock;
> +	}

[Severity: Medium]
When ICE_FLAG_FD_ENA is clear and full-mask IPv4 rules are now routed to
ACL, does ice_set_channels() still prevent shrinking Rx queues while those
ACL rules are active?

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

Because that check is gated on ICE_FLAG_FD_ENA, ethtool -L can proceed to
ice_vsi_recfg_qs() with fewer Rx queues while live ACL TCAM entries still
steer matching packets to disabled queue indices, dropping that traffic.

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
Can a concurrent aRFS sync race with ice_fdir_has_input_set_conflict() and
cause a rule that should fall back to ACL to fail with -EINVAL?

ice_fdir_has_input_set_conflict() checks ice_is_arfs_using_perfect_flow()
without pf->arfs_sync_lock and drops hw->fdir_fltr_lock before
ice_add_ntuple_ethtool() commits to the Flow Director path, while
ice_sync_arfs_fltrs() updates active counters under pf->arfs_sync_lock
only:

CPU0 (ethtool)                     CPU1 (ice_service_task)
ice_add_ntuple_ethtool()
  ice_fdir_has_input_set_conflict()
    lock(&hw->fdir_fltr_lock)
    ice_is_arfs_using_perfect_flow() -> false
    unlock(&hw->fdir_fltr_lock)
                                   ice_sync_arfs_fltrs()
                                     lock(&pf->arfs_sync_lock)
                                     ice_arfs_add_flow_rules()
                                       active_*_cnt: 0 -> 1
                                     unlock(&pf->arfs_sync_lock)
  lock(&hw->fdir_fltr_lock)
  ice_cfg_fdir_xtrct_seq()
    ice_fdir_set_hw_fltr_rule()
      ice_is_arfs_using_perfect_flow() -> true  <-- returns -EINVAL

Dropping hw->fdir_fltr_lock here also leaves a window for ice_unload() ->
ice_deinit_fdir() to clear ICE_FLAG_FD_ENA before the FDir path re-acquires
the lock, returning -EOPNOTSUPP instead of using ACL.

[ ... ]

> @@ -2063,14 +2173,23 @@ __ice_ntuple_update_list_entry(struct ice_pf *pf,=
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
> @@ -2085,16 +2204,18 @@ __ice_ntuple_update_list_entry(struct ice_pf *pf,=
 struct ice_ntuple_fltr *input,
>  		if (!old_fltr->acl_fltr &&
> -		    (!input || input->flow_type !=3D old_fltr->flow_type) &&
> +		    (!input || input->acl_fltr ||
> +		     input->flow_type !=3D old_fltr->flow_type) &&
>  		    !hw->fdir_fltr_cnt[old_fltr->flow_type])
>  			/* we just deleted the last filter of flow_type so we
>  			 * should also delete the HW filter info.
>  			 */
>  			ice_fdir_do_rem_flow(pf, old_fltr->flow_type);
> -		else if (old_fltr->acl_fltr &&
> +		else if (old_fltr->acl_fltr && !acl_del_failed &&
>  			 (!input || !input->acl_fltr) &&
>  			 !hw->acl_fltr_cnt[old_fltr->flow_type])
>  			ice_acl_rem_flow(hw, old_fltr->flow_type);

[Severity: Medium]
If replacing the last ACL filter of a flow type with a Flow Director filter
hits a non-ENOENT error in ice_del_acl_ethtool(), does skipping
ice_acl_rem_flow() leave an orphaned hw->acl_prof[flow]->seg that blocks
future input sets?

Because hw->acl_fltr_cnt[flow] is still decremented to 0 and old_fltr is
freed, hw_prof->seg remains non-NULL with the old input set.  When a later
ACL filter of that flow type uses a different input set,
ice_acl_prof_add_ethtool() rejects it with -EINVAL on memcmp(hw_prof->seg,
seg, sizeof(*seg)) without checking hw->acl_fltr_cnt[flow] =3D=3D 0 to retry
ice_acl_rem_flow(), so different-input-set ACL rules stay blocked until
ntuple is toggled or the device resets.

[ ... ]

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

[Severity: Medium]
Does calling ice_arfs_flush_fltrs_by_flow_type() synchronously here stall
rtnl_lock() and ice_service_task() when many aRFS rules are active?

__dev_ethtool() holds global rtnl_lock() across this path while
ice_arfs_flush_fltrs_by_flow_type() takes pf->arfs_sync_lock and deletes
all in-hardware aRFS entries of flow_type (up to ICE_FDIR_MAX_FLTRS).
With a 256-descriptor control VSI Tx ring, bulk deletion hits repeated
msleep_interruptible(1) waits in ice_prgm_fdir_fltr() alongside O(N^2)
devm_kfree() scans, stalling host-wide network configuration and blocking
ice_service_task().  Updating the sole ACL rule of a flow type in place
also hits this path because old_fltr decrements acl_fltr_cnt to 0 first.

Detaching the entries under vsi->arfs_lock and deferring the hardware
deletes out of rtnl_lock() would avoid the stall.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215191529.2303=
2-1-marcin.szycik@linux.intel.com?part=3D13
