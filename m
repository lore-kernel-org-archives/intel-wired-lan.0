Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A748606A322
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 19:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VWXrXvdU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xv/3qUwh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1637360D65;
	Tue, 15 Dec 2026 19:42:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 08-juORgZ9rb; Tue, 15 Dec 2026 19:42:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A871B60D94
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797363777;
	b=MBT+rbApiFBS8Q7wDBW8TTWAz24SnFVwyPTCf8LzoXOvR40MvIqNi2NxBnU3pXzvgSfB
	 UyILzkMCAsUg6oVoRW3o1SuzQR3Eij1DxM3FJmItbcK1T+OM218uqdTezTvObuCe19RKX
	 HUqN1wMRMtmFV4FY/uafNJu12bZWlDGn0oluJL3cisbxJDgw0DVKPHNUX0dkWXCff6PzT
	 Sa6l7yMZjV88PE3jB7gJCtURO67VW7v9+0fqBdvQmLd0dYb5z9alEhuWTwrmEdpapJOQM
	 xaq0heipPoKSDo2qhooYlHLw9lLrLnm3Jds5Xwq3coktAvPWkELBUGPPVQjJrt8XzOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797363777;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=jb2bk296jYgu/UJCIBvDtsCMHxAGKCKc9uBy8hW/VPQ=;
	b=VI+/1Lpxz/2HmqWtnYdUs0nWkiKrRn5Y4tSOqK7wBX4CJ4jdJouoKiIzkjPiIRSVBvzD
	 yhwYa144aNxt+jzS6Gd/wYFEAVv3vLTpEMsUR5nJuaNx21vTPItuzTwP1w5wLp3wdqNvN
	 9QI8xHpuK8RICgaoc25Rn7KISTGc7OkhwtJrKMWlAySOyDly2dg9c2FKv2m+GpnOj7ghG
	 OiH/BQaBSiWLIVzq6eWXm6f+fVU5ZaKLqIVwhgHJHG4Lx9aQYy++ollDBbmC2dQuGDh0S
	 E4B0QWTxlqSWynxUY9pjBMgQzjoZQ1nmZ/lEWtpSIfgnPVLhX6d6BtqzVPdM/UIvXCw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797363777;
	bh=jb2bk296jYgu/UJCIBvDtsCMHxAGKCKc9uBy8hW/VPQ=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=VWXrXvdU9Oov2flMVKuxWNDdMxApRaSd7GUjPGrfH7oyLZog3vuwXdND0N5GYhvmO
	 BLSK0n/D7VCRo69T4uj5KVQ5ahUov/II79uoRhIwUR4htGsQgj4ISywZP60x+9lMA8
	 Q+y+88vtBD5ycv7Pw+BDrCPOwTEehkqFs5WPRnPlorgnP/IRKMe/LBxrY1ioj+nbhA
	 tVOl+xMkJGjwsKCN52MA1e1SZ/B3+fI6I1aLVGjLWafFnSPLwey1iWkt/IBiDfUy9w
	 tWquZYnfKwTPJQCj1TsWALzLGYd03u35u2HNb3/fj76xPJit5zmCIeGhSe7z01fs/5
	 UQ/DpCcOI6iug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A871B60D94;
	Tue, 15 Dec 2026 19:42:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D5871BF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:42:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E808C81F45
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:42:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 85I-Cs3x-JJQ for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 19:42:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 585F181F42
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Xv/3qUwh
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 585F181F42
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:42:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9C48540BA8;
 Tue, 15 Dec 2026 19:42:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62CC31F00936;
 Tue, 15 Dec 2026 19:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797363773;
 bh=jb2bk296jYgu/UJCIBvDtsCMHxAGKCKc9uBy8hW/VPQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Xv/3qUwhyUOg75NF/nUjuIZ7T9/DrPIO3/E08VEoIqh42/CF7/mX6YPe0Vu0nJ0J+
 RMD3muds8ILg37tdP2ZMAKWOwd8d2WMjauSMrka7MYGZecU/CP01DRmwJNumwV56gg
 akNVCckyXRdVcGxd1kfeN6MvArpwzXfSmqQW8TDhxkEw1TzV+7K1XrrC6HFZ2Tjff/
 aS5i19Py4MW20boXgYuxUGSGgzuRh2WO7r67cSSWrzOxnC+L7ALHQk3b2Fk/3ejIH0
 bsKErTT8EIX+2WUWSoNJCXIPWQ+q6GcI4WzPr7e3y7+rQauV0F3/mDxQ3UXD7HEzQO
 9zRwVWO1yf/+Q==
Message-ID: <sashiko-outbox-271365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v6 11/13] ice: add ACL reset recovery and
 NTUPLE feature toggle
To: "Marcin Szycik" <marcin.szycik@linux.intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261215191529.23032-12-marcin.szycik@linux.intel.com>
References: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
 <20261215191529.23032-12-marcin.szycik@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:42:53 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] ice: ice_set_channels() ignores active ACL filters when FD is
  disabled
- [Medium] ice: rtnl_lock() stalls on fdir_fltr_lock during ACL init and
  rebuild
- [Medium] ice: ACL-to-FDir error path omits FDir profile rollback
- [Medium] ice: ACL-to-FDir replacement races ctrl VSI reset teardown
- [Medium] ice: probe-time ACL profile scan takes write lock 128 times
  without abort
- [Medium] ice: hw->fdir_fltr_lock destroyed before service task stops
  on teardown
- [Medium] ice: ice_rebuild() unconditionally initializes ACL table
  before netdev attach
- [Medium] ice: ice_setup_tc_mqprio_qdisc() leaves clobbered ch_rss_size
  on -EBUSY
- [Low] ice: unlocked hw->ntuple_active_fltr_cnt read in ice_get_rxnfc()
- [Low] ice: ice_acl_del_all_fltrs() does O(N^2) scan and redundant AQ
  tear-down
--

commit c09f17657e3d7084215b7b76eb3b568589e68e35
Author: Marcin Szycik <marcin.szycik@linux.intel.com>

ice: add ACL reset recovery and NTUPLE feature toggle

This commit wires ACL filter dispatch into ethtool ntuple, tracks ACL
enablement via ICE_FLAG_ACL_ENA for the NTUPLE feature toggle, and adds
reset recovery to recreate the ACL table and replay flow profiles and
filters during PF resets.

> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool.c b/drivers/net/e=
thernet/intel/ice/ice_ethtool.c
> index eb9e39a4e6829..d9746849c51af 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ethtool.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool.c
> @@ -3131,8 +3131,9 @@ ice_get_rxnfc(struct net_device *netdev, struct eth=
tool_rxnfc *cmd,
>  	switch (cmd->cmd) {
>  	case ETHTOOL_GRXCLSRLCNT:
>  		cmd->rule_cnt =3D hw->ntuple_active_fltr_cnt;
> -		/* report max rule count */
> -		cmd->data =3D ice_ntuple_get_max_fltr_cnt(hw);
> +		mutex_lock(&hw->fdir_fltr_lock);
> +		cmd->data =3D ice_ntuple_get_tbl_size(hw);
> +		mutex_unlock(&hw->fdir_fltr_lock);
>  		ret =3D 0;
>  		break;
>  	case ETHTOOL_GRXCLSRULE:

[Severity: Low]
Should cmd->rule_cnt =3D hw->ntuple_active_fltr_cnt move inside
hw->fdir_fltr_lock?

ice_rebuild() and ice_prepare_for_reset() -> ice_remove_q_channels() now
decrement hw->ntuple_active_fltr_cnt under hw->fdir_fltr_lock without
holding rtnl_lock. Reading it outside the lock here introduces a data race
and can return a torn snapshot where cmd->rule_cnt and cmd->data disagree.

[Severity: Medium]
Can acquiring hw->fdir_fltr_lock here stall global rtnl_lock() across the
system during probe and resets?

ETHTOOL_GRXCLSRLCNT runs under rtnl_lock() with no reset-in-progress check.
Because ice_load() registers the netdev before ice_init_acl() runs, and
both ice_init_acl() and ice_rebuild() hold hw->fdir_fltr_lock across
ice_acl_create_hw() (up to 128 profile-reset change-lock cycles plus up to
3,072 table-initialization AdminQ commands and filter replay), any
concurrent ethtool -n query will block unrelated netdev and routing
operations until the entire AdminQ sequence completes.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/driver=
s/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> index 9dfff754588fd..e0e6085846255 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c

[ ... ]

> @@ -1826,6 +1922,28 @@ static int ice_del_acl_ethtool(struct ice_hw *hw, =
struct ice_ntuple_fltr *fltr)
>  					  ICE_FLOW_ENTRY_HANDLE_INVAL);
>  }
> =20
> +/**
> + * ice_acl_del_all_fltrs - Delete all ACL filters from the filter list
> + * @vsi: the VSI being changed
> + *
> + * This function needs to be called while holding hw->fdir_fltr_lock
> + */
> +void ice_acl_del_all_fltrs(struct ice_vsi *vsi)
> +{
> +	struct ice_ntuple_fltr *f_rule, *tmp;
> +	struct ice_hw *hw =3D &vsi->back->hw;
> +
> +	list_for_each_entry_safe(f_rule, tmp, &hw->fdir_list_head, fltr_node) {
> +		if (!f_rule->acl_fltr)
> +			continue;
> +
> +		ice_del_acl_ethtool(hw, f_rule);
> +		ice_ntuple_update_cntrs(hw, f_rule, false);
> +		list_del(&f_rule->fltr_node);
> +		kfree(f_rule);
> +	}
> +}

[Severity: Low]
Does ice_acl_del_all_fltrs() do unnecessary O(N^2) entry-list scans and
per-entry AdminQ teardown?

For each ACL rule, ice_del_acl_ethtool() -> ice_flow_rem_entries_by_id()
linearly scans every ACL profile's entries list and issues 6 synchronous
AdminQ commands (3 action memories and 3 TCAM slices). In ice_deinit_acl()
this runs immediately before ice_acl_destroy_tbl() deallocates the entire
ACL table in firmware, and in ice_vsi_manage_acl() and
ice_remove_q_channels() tearing down profiles via ice_acl_rem_flows() first
would already drain prof->entries in O(N).

[ ... ]

> @@ -2235,7 +2435,9 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, str=
uct ethtool_rxnfc *cmd)
>  	hw =3D &pf->hw;
>  	dev =3D ice_pf_to_dev(pf);
> =20
> -	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags) && !pf->hw.acl_tbl)
> +	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags) &&
> +	    !(test_bit(ICE_FLAG_ACL_ENA, pf->flags) &&
> +	      READ_ONCE(hw->acl_max_fltr)))
>  		return -EOPNOTSUPP;

[Severity: Medium]
Does ice_set_channels() still miss active ACL filters when Flow Director is
disabled?

ice_set_pf_caps() now sets ICE_FLAG_ACL_ENA unconditionally and
ice_add_ntuple_ethtool() allows programming ACL rules even when
ICE_FLAG_FD_ENA is clear. However, ice_set_channels() still gates its
active-filter guard on ICE_FLAG_FD_ENA:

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

When Flow Director is unavailable or disabled and ACL rules are active,
ethtool -L can reduce Rx queues without rejecting or deleting those rules,
leaving ACL entries (and ice_acl_replay_fltrs() after a reset) steering
packets to disabled or non-existent queues.

[ ... ]

> @@ -2317,6 +2537,23 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, st=
ruct ethtool_rxnfc *cmd)
>  	input->fdid_prio =3D ICE_FXD_FLTR_QW1_FDID_PRI_THREE;
>  	input->comp_report =3D ICE_FXD_FLTR_QW0_COMP_REPORT_SW_FAIL;
> =20
> +	/* Program the FDir rule before removing the ACL rule it replaces,
> +	 * so that a failure leaves the ACL rule in place.
> +	 */
> +	if (old_fltr && old_fltr->acl_fltr) {
> +		ret =3D ice_fdir_write_all_fltr(pf, input, true);
> +		if (ret) {
> +			ice_fdir_write_all_fltr(pf, input, false);
> +			goto release_lock;
> +		}
> +
> +		ret =3D ice_ntuple_update_list_entry(pf, input, fsp->location);
> +		if (ret)
> +			ice_fdir_write_all_fltr(pf, input, false);
> +
> +		goto release_lock;
> +	}

[Severity: Medium]
Does this error path leak the Flow Director hardware profile configured by
ice_cfg_fdir_xtrct_seq()?

When hw->fdir_fltr_cnt[flow] is zero and the replacement rule is
non-perfect, ice_cfg_fdir_xtrct_seq() replaces the default 4-tuple profile
in hardware and clears hw->fdir_perfect_fltr. If ice_fdir_write_all_fltr()
or ice_ntuple_update_list_entry() then fails, jumping straight to
release_lock without calling ice_fdir_do_rem_flow() leaves the unused
non-perfect profile programmed and hw->fdir_perfect_fltr cleared, causing
aRFS to return -EOPNOTSUPP for that flow type until reset or NTUPLE toggle.

[Severity: Medium]
Can this ACL-to-FDir replacement race with a reset tearing down the control
VSI's Tx ring?

ice_add_ntuple_ethtool() checks ice_is_reset_in_progress() before taking
hw->fdir_fltr_lock and does not recheck it after acquiring the lock. Unlike
the normal FDir path, which calls ice_ntuple_update_list_entry() (and its
locked reset check) before programming hardware, this branch calls
ice_fdir_write_all_fltr() first:

CPU0                                 CPU1
ice_add_ntuple_ethtool()
  ice_is_reset_in_progress() =3D=3D false
                                     ice_reset_subtask()
                                       set reset-in-progress bit
                                       ice_prepare_for_reset()
                                         mutex_lock(&hw->fdir_fltr_lock)
                                         ...
                                         mutex_unlock(&hw->fdir_fltr_lock)
                                         ice_pf_dis_all_vsi()
                                           ice_dis_vsi(ctrl_vsi)
                                             ice_vsi_close(ctrl_vsi)
                                               ice_free_tx_ring()
  mutex_lock(&hw->fdir_fltr_lock)
  ice_fdir_write_all_fltr()
    ice_prgm_fdir_fltr(ctrl_vsi, ...)  <-- use-after-free on tx_rings[0]

For ICE_VSI_CTRL, ice_dis_vsi() closes the VSI and frees its Tx ring
without holding rtnl_lock or hw->fdir_fltr_lock, so ice_prgm_fdir_fltr()
can write to tx_ring->tx_buf and tx_ring->desc concurrently with their
deallocation. In addition, if a reset begins between
ice_fdir_write_all_fltr() and ice_ntuple_update_list_entry(), the -EBUSY
return causes a rollback ice_fdir_write_all_fltr(..., false) during the
reset instead of keeping SW in sync via __ice_ntuple_update_list_entry().

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_flow.c b/drivers/net/ethe=
rnet/intel/ice/ice_flow.c
> index dedfbbabbbe74..4071ecb30007a 100644
> --- a/drivers/net/ethernet/intel/ice/ice_flow.c
> +++ b/drivers/net/ethernet/intel/ice/ice_flow.c

[ ... ]

> @@ -1683,12 +1678,106 @@ static int ice_flow_acl_disassoc_scen(struct ice=
_hw *hw,
>  	}
> =20
>  	err =3D ice_aq_program_acl_prof_xtrct(hw, prof_id, &buf, NULL);
> +	if (!err)
> +		clear_bit(prof_id, hw->acl_hw_prof_assoc);
> =20
>  out:
>  	ice_release_change_lock(hw);
>  	return err;
>  }

[ ... ]

> +void ice_flow_acl_reset_pf_profs(struct ice_hw *hw)
> +{
> +	for (u8 prof_id =3D 0; prof_id < ICE_ACL_MAX_PROF; prof_id++) {
> +		if (hw->reset_ongoing)
> +			break;
> +		ice_flow_acl_reset_prof_id(hw, prof_id);
> +	}
> +}

[Severity: Medium]
Does ice_flow_acl_reset_pf_profs() need to take the device-wide write
change lock 128 times on every probe without aborting on persistent errors?

At probe, ice_acl_create_hw() runs this 128-profile scan before checking
whether ACL table creation is even supported, and
ice_flow_acl_reset_prof_assoc() unconditionally acquires
ICE_CHANGE_LOCK_RES_ID for write before querying the profile. Because
ice_acquire_res() busy-waits with mdelay(10) up to 1 second per lock
attempt and ice_flow_acl_reset_prof_id() discards all errors, devices
without ACL support still execute 128 lock-query-unlock cycles and a
persistent change-lock or AdminQ timeout without hw->reset_ongoing set can
stall probe for over two minutes while holding devl_lock and
hw->fdir_fltr_lock. Querying unlocked first and breaking on persistent or
unsupported-opcode errors would avoid the unnecessary write-lock traffic
and timeouts.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 01ab68704f2bc..f3b9c12c77988 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -8002,6 +8111,46 @@ static void ice_rebuild(struct ice_pf *pf, enum ic=
e_reset_req reset_type)
>  		ice_rebuild_arfs(pf);
>  	}
> =20
> +	mutex_lock(&hw->fdir_fltr_lock);
> +	if (hw->acl_prof) {
> +		/* The stale HW table SW state left by the reset was already
> +		 * dropped in ice_prepare_for_reset(); hold fdir_fltr_lock
> +		 * across the hw->acl_prof check, recreating the HW
> +		 * table/scenario and replaying flow profiles from preserved
> +		 * SW state, so a concurrent ethtool ACL add cannot race the
> +		 * check or see half-rebuilt state. Rebuild regardless of
> +		 * ICE_FLAG_ACL_ENA, since replaying while ntuple is disabled
> +		 * is already a no-op, and this keeps HW state consistent
> +		 * with the preserved SW state for whenever it is
> +		 * re-enabled.
> +		 *
> +		 * hw->acl_tbl is always NULL here: ice_prepare_for_reset()
> +		 * for this reset already freed it, and ice_init_acl() does
> +		 * not create a table while a reset is in progress.
> +		 *
> +		 * If the DDP package reload failed and the PF entered Safe
> +		 * Mode, ACL cannot be used (probe skips ACL init in Safe
> +		 * Mode too), so only drop the preserved SW state.
> +		 */
> +		if (ice_is_safe_mode(pf)) {
> +			err =3D -EOPNOTSUPP;
> +		} else if (!ice_acl_create_hw(pf, false)) {
> +			err =3D ice_acl_replay_flows(hw);
> +			if (!err)
> +				err =3D ice_acl_replay_fltrs(pf);
> +		} else {
> +			err =3D -EIO;
> +		}
> +
> +		if (err) {
> +			dev_err(dev, "Failed to rebuild ACL\n");
> +			if (vsi)
> +				ice_acl_del_all_fltrs(vsi);
> +			ice_acl_rem_flows(hw);
> +		}
> +	}
> +	mutex_unlock(&hw->fdir_fltr_lock);

[Severity: Medium]
Can ice_rebuild() (or ice_prepare_for_reset()) lock hw->fdir_fltr_lock
after ice_deinit_pf() has already destroyed it?

During ice_remove() and ice_devlink_reinit_down(), ice_deinit_pf() destroys
pf->hw.fdir_fltr_lock before ice_deinit_dev() calls
ice_service_task_stop(pf) to cancel and fence pf->serv_task:

CPU0                                  CPU1
ice_remove() / ice_devlink_reinit_down()
  ice_unload()
                                      ice_service_task()
                                        ice_reset_subtask()
  ice_deinit_pf()
    mutex_destroy(&hw->fdir_fltr_lock)
                                          ice_rebuild()
                                            mutex_lock(&hw->fdir_fltr_lock)
                                              <-- locks destroyed mutex
  ice_deinit_dev()
    ice_service_task_stop()

Moving hw->fdir_fltr_lock init and destroy to ice_init_dev() and
ice_deinit_dev() (after ice_service_task_stop()) would keep the mutex valid
for the full lifetime of the service task.

[Severity: Medium]
Is it necessary to unconditionally recreate and zero the ACL table here
before netif_device_attach(), even when no ACL filters are configured or
NETIF_F_NTUPLE is disabled?

ice_acl_create_hw() -> ice_acl_create_tbl() -> ice_acl_init_tbl() issues up
to 3,072 synchronous AdminQ commands per PF (12,288 across a 4-PF or 8-PF
NIC on device-wide resets), each spinning in ice_sq_done(). Running this
before netif_device_attach(), link restoration, RDMA finalization, and LAG
rebuild extends recovery downtime on every reset even when ACL is unused.

[ ... ]

> @@ -9394,6 +9545,17 @@ static int ice_setup_tc_mqprio_qdisc(struct net_de=
vice *netdev, void *type_data)
>  				   ret);
>  			return ret;
>  		}
> +
> +		mutex_lock(&pf->hw.fdir_fltr_lock);
> +		ret =3D ice_acl_has_fwd_fltr_beyond(&pf->hw,
> +						  mqprio_qopt->qopt.offset[0] +
> +						  mqprio_qopt->qopt.count[0]);
> +		mutex_unlock(&pf->hw.fdir_fltr_lock);
> +		if (ret) {
> +			netdev_err(netdev, "ACL ntuple filters direct to queues outside TC0; =
delete them before configuring ADQ\n");
> +			return -EBUSY;
> +		}
> +
>  		memcpy(&vsi->mqprio_qopt, mqprio_qopt, sizeof(*mqprio_qopt));
>  		set_bit(ICE_FLAG_TC_MQPRIO, pf->flags);
>  		/* don't assume state of hw_tc_offload during driver load

[Severity: Medium]
Does returning -EBUSY here leave vsi->ch_rss_size overwritten with the
rejected configuration's value?

When replacing an already-active mqprio ADQ qdisc, __tc_modify_qdisc()
invokes ice_setup_tc_mqprio_qdisc() for the new qdisc before grafting out
the existing one. ice_validate_mqprio_qopt() writes vsi->ch_rss_size in
place before ice_acl_has_fwd_fltr_beyond() runs, so a rejected replacement
leaves the active ADQ qdisc running with a corrupted vsi->ch_rss_size that
will misconfigure the main VSI's RSS LUT on the next PF reset or VSI
rebuild. Checking ice_acl_has_fwd_fltr_beyond() before mutating
vsi->ch_rss_size (or saving and restoring it on error) would preserve the
active ADQ state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215191529.2303=
2-1-marcin.szycik@linux.intel.com?part=3D11
