Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A600606A334
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=8d4Pmx5u;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g598eMin
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 36FE582347;
	Fri, 18 Dec 2026 14:28:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VQzFi6DEaKxq; Fri, 18 Dec 2026 14:28:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 068758234A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797604126;
	b=E/WRhamCLoIMWE4WL7V/4M7Q5naaIo6uuAy75BAc0YQhZkZhg6FkpaQ6e+PQMGCQIEp+
	 UCzRmOyH1ef1CjsP1wANbJzUVL7ZQsHFwdA40I1KsHfs6fI6sroiPTdW7LESC9YTTsCod
	 uHfaMIH8pCtNYU+04btCb3G1Y32GgbqdjY7GSGnGswseimJ/Nw8Hd+hRstaLy7zvdI4YZ
	 xEsbWC3LuZWCSoR7kn38OIXwjPbpIEvvr8U8h1sAHfDA97AEtIOqe00H1BiRqo5FR0TQx
	 wIZo4PO3Q9MZx+l02ZqT6bxNFgMgrh0iON9vlTT2FRY+nfWaJ9SelwomXZooCm5HgaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797604126;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=xx0Bzm0F1i/qwvGmdIrHC3E/wHcaJJ3iu+e1DM5B6Y8=;
	b=tRZ4DSIPrBRKwzZDA3WtQ1YhjrvxjB1CqIOFzZjxv/HUaj3RKZ3G7qlB1P5A24gTztlL
	 ASVWSWUxYkC2LsHK9qnE4NpU8UeEZj8XXveot4JuTZ5H66iCwhgAfJhxgPAf92KM7QABE
	 CAcdECxKn6VuAcYXL0yYefMVR+NhRJ6NnY5shMPqMF4jp3iq0ujTgIgHje+kbrQQGwfex
	 7/12pLAcxwcsDF7dahUTAqFWho+TiEElrcmKGBVVPqrmJem+xr3f28QyZRquiMxFOe5Zc
	 jTMBizNURhRgOtfdYJOWcsSQgH0hhHfVYcEOpjLq3V286H5vsPqQ00yovZ/dDA+Bk5Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797604126;
	bh=xx0Bzm0F1i/qwvGmdIrHC3E/wHcaJJ3iu+e1DM5B6Y8=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=8d4Pmx5umvqRayy4nBSRwYjTDnfdAAD8uX+YOOzxjvWNdckKvxdWGeXAW656A87Oa
	 MoT4BMjbXtub/UxAKLixM0+ss9awWlB6LOL0Cb1tX9hx3vXApJ07tjitN+pZdC+I22
	 S6J60OSgeJZPoQsy+PEAjxpFmqbCztjqvgsaRCYlS9j2yXKpDeExjNsuFumVGLYG5J
	 OaeUuQKpqA7in7Qi/s1UQRCNDzdxU7TvejBUyjKlX1ibKqzXmo25wXHCKQY4GQJaWr
	 Eo01r1KHW1NWrpbTyADGH4w+1n9AYHgoiX9zIB0ky9QEDTB066p4XVbopus91ilPXQ
	 Nc/nvsZzuowUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 068758234A;
	Fri, 18 Dec 2026 14:28:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F98E169
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:28:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0119C40662
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:28:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jPZorYAywPo4 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:28:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8CFA2402F5
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=g598eMin
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8CFA2402F5
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:28:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E98376191C;
 Fri, 18 Dec 2026 14:28:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892551F000DB;
 Fri, 18 Dec 2026 14:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797604121;
 bh=xx0Bzm0F1i/qwvGmdIrHC3E/wHcaJJ3iu+e1DM5B6Y8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=g598eMinQwdRQ0xP+qVRU4m/sbA8MyHlo7fph3pTmB3pyCj8w4Os3y/mgrSx26l0N
 ywOSDi0DMRWeCfuSAeP5kVI9EzdSBHWpJ6VAfUQsJVfXltDMOKMr64WfXCdmdm0Z3w
 use75xQYaqJO0+iUoquTawHTP2Q7MBDcxOSZYZTY12qGDtQm0cqzgxr6z7rw7RC1pp
 j8I7vsK8VxyB4dnANECT1o9O8tU0MbZSh5oxrAmLm1huhqFGYcOrGHbuWhtP89WUtx
 mQG0LlNHzSofw7DyFcPBGfnVGxLSL6E8IBlG0Pk5jYgLnfsdgPLsWrhEOE9zFcHygT
 RZ/LXFK5KqDQg==
Message-ID: <sashiko-outbox-277925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v7 11/13] ice: add ACL reset recovery and
 NTUPLE feature toggle
To: "Marcin Szycik" <marcin.szycik@linux.intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261218140021.20529-12-marcin.szycik@linux.intel.com>
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
 <20261218140021.20529-12-marcin.szycik@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:28:41 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] ice: ice_set_channels() misses active ACL filters when FDir
  is disabled
- [Medium] ice: ACL-to-FDir error path in ice_add_ntuple_ethtool() leaks
  FDir profile
- [Medium] ice: probe-time ACL profile scan takes write change lock 128
  times
- [Medium] ice: ethtool rxnfc queries stall rtnl_lock() during ACL init
  and rebuild
- [Medium] ice: ice_rebuild() unconditionally zeroes ACL table before
  netdev attach
- [Medium] ice: hw->fdir_fltr_lock destroyed before service task stops
  on teardown
- [Low] ice: unlocked hw->ntuple_active_fltr_cnt read in ice_get_rxnfc()
- [Low] ice: TOCTOU race on table size and acl_max_fltr in
  ice_add_ntuple_ethtool()
- [Low] ice: ice_acl_del_all_fltrs() does O(N^2) scan and redundant AQ
  teardown
--

commit 6c10702669706ac9dab053c48c189826c2c419d4
Author: Marcin Szycik <marcin.szycik@linux.intel.com>

ice: add ACL reset recovery and NTUPLE feature toggle

This commit adds PF reset recovery for ACL tables, flow profiles, and
filters, gates ACL offload on a new ICE_FLAG_ACL_ENA flag tied to
NETIF_F_NTUPLE, and wires partial-mask ethtool ntuple filter dispatch to
the ACL block.

[ ... ]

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

[Severity: Low]
Should hw->ntuple_active_fltr_cnt also be read under hw->fdir_fltr_lock
here?

ice_get_rxnfc() holds only rtnl_lock, while the service task updates
hw->ntuple_active_fltr_cnt under hw->fdir_fltr_lock without rtnl_lock
(for example in ice_rebuild() -> ice_acl_del_all_fltrs()).  Reading it
before taking the mutex causes a data race and can return a torn snapshot
with cmd->rule_cnt > cmd->data if an ACL rebuild failure clears the filters
and resets hw->acl_max_fltr in between.

[Severity: Medium]
Can taking hw->fdir_fltr_lock here stall global rtnl_lock() during ACL init
and reset rebuild?

ice_get_rxnfc() runs under rtnl_lock() with no reset check, while
ice_init_acl() (after ice_register_netdev()) and ice_rebuild() now hold
hw->fdir_fltr_lock across ice_acl_create_hw() and filter replay.  That
covers hundreds to thousands of synchronous AdminQ commands and firmware
change-lock polling, so a concurrent ethtool -n query blocks unrelated
host-wide control-plane operations until ACL setup finishes.

> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/driver=
s/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> index efca955a4e5dc..dd2c5f851da75 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c

[ ... ]

> @@ -1827,6 +1923,28 @@ static int ice_del_acl_ethtool(struct ice_hw *hw, =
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
Does ice_acl_del_all_fltrs() need to remove each ACL entry individually in
hardware before ice_acl_rem_flows() and ice_acl_destroy_tbl()?

For every ACL filter, ice_del_acl_ethtool() calls
ice_flow_rem_entries_by_id(), which scans all ACL profiles and entries
(O(N^2) overall) and issues four synchronous AdminQ commands per entry.
In ice_deinit_acl(), ice_acl_destroy_tbl() immediately deallocates the
entire table anyway; in recovery-mode ice_remove(), failing AdminQ calls
leave entries marked acl_hw_stale on prof->entries so ice_acl_rem_flows()
and ice_acl_destroy_tbl() retry them again.  Removing profiles first in
ice_vsi_manage_acl() and ice_remove_q_channels() already drains
prof->entries linearly in ice_flow_rem_prof_sync().

[ ... ]

> @@ -2253,13 +2455,31 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, s=
truct ethtool_rxnfc *cmd)
>  	if (fsp->flow_type & FLOW_MAC_EXT)
>  		return -EINVAL;
> =20
> -	max_location =3D ice_ntuple_get_max_fltr_cnt(hw);
> +	mutex_lock(&hw->fdir_fltr_lock);
> +	max_location =3D ice_ntuple_get_tbl_size(hw);
> +	mutex_unlock(&hw->fdir_fltr_lock);
>  	if (fsp->location >=3D max_location) {
>  		dev_err(dev, "Failed to add filter. The number of ntuple filters or pr=
ovided location exceed max %d.\n",
>  			max_location);
>  		return -ENOSPC;
>  	}
> =20
> +	/* ACL filter */
> +	if (test_bit(ICE_FLAG_ACL_ENA, pf->flags) &&
> +	    READ_ONCE(hw->acl_max_fltr) && ice_is_acl_filter(fsp)) {
> +		/* The ACL programming path does not honor flex byte
> +		 * (user-def) constraints. Routing a flex filter to ACL would
> +		 * silently drop the flex match and offload a much broader
> +		 * rule than requested, so reject it explicitly instead.
> +		 */
> +		if (userdata.flex_fltr) {
> +			dev_err(dev, "Failed to add filter. Flex byte (user-def) filters cann=
ot be offloaded to ACL.\n");
> +			return -EOPNOTSUPP;
> +		}
> +
> +		return ice_acl_add_rule_ethtool(vsi, cmd);
> +	}

[Severity: Low]
Is there a TOCTOU race after dropping hw->fdir_fltr_lock here before
reacquiring it on the FDir or ACL add path?

When the interface is down and not in switchdev mode, ice_dis_vsi() skips
rtnl_lock(), so a reset with a failed ACL rebuild can complete between
releasing hw->fdir_fltr_lock here and reacquiring it later.  Because
neither path rechecks fsp->location against ice_ntuple_get_tbl_size(hw)
under the lock, an FDir rule can be accepted past the post-reset table
size and inflate future table-size reports.

Also, if a reset starts before the unlocked READ_ONCE(hw->acl_max_fltr)
check and ice_prepare_for_reset() zeroes hw->acl_max_fltr, a partial-mask
rule falls through to the FDir path and returns -EOPNOTSUPP instead of
-EBUSY.

[ ... ]

> @@ -2318,6 +2545,23 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, st=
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
Does this error path leak the Flow Director profile configured earlier by
ice_cfg_fdir_xtrct_seq()?

When hw->fdir_fltr_cnt[flow] is zero and a non-perfect FDir rule replaces
an ACL rule, ice_cfg_fdir_xtrct_seq() removes the default 4-tuple perfect
profile, installs the non-perfect profile, and clears the flow type in
hw->fdir_perfect_fltr.  If ice_fdir_write_all_fltr() or
ice_ntuple_update_list_entry() then fails, jumping straight to
release_lock leaves that profile orphaned with zero active FDir filters
and leaves aRFS returning -EOPNOTSUPP for that flow type.  Calling
ice_fdir_do_rem_flow() when !hw->fdir_fltr_cnt[input->flow_type] would
restore the default profile.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_flow.c b/drivers/net/ethe=
rnet/intel/ice/ice_flow.c
> index 42cdeefac934c..715d05c004c23 100644
> --- a/drivers/net/ethernet/intel/ice/ice_flow.c
> +++ b/drivers/net/ethernet/intel/ice/ice_flow.c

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
Can this loop contend on the device-wide change lock 128 times per PF on
every probe and devlink reload, or stall for over two minutes on a
persistent timeout?

ice_acl_create_hw() calls ice_flow_acl_reset_pf_profs() unconditionally at
probe before ice_acl_create_tbl() while holding devl_lock and
hw->fdir_fltr_lock, even on devices without ACL support.  Each iteration
takes ICE_CHANGE_LOCK_RES_ID for write in ice_flow_acl_reset_prof_assoc()
before querying the profile, and ice_acquire_res() busy-waits with
mdelay(10) for up to 1000 ms under contention.  Because
ice_flow_acl_reset_prof_id() ignores all errors and the loop only breaks
on hw->reset_ongoing, a persistent change-lock or AdminQ timeout repeats
that 1-second busy-wait 128 times.

Doing an unlocked ice_aq_query_acl_prof() pre-check to skip clean profiles
and aborting the loop on persistent or unsupported-opcode errors would
avoid both the cross-PF contention and the stall.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 2170e4a6bfa2d..00a3420bb3c55 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -3973,6 +3995,9 @@ static void ice_set_pf_caps(struct ice_pf *pf)
>  				       func_caps->fd_fltr_best_effort);
>  	}
> =20
> +	/* ACL is always initially available */
> +	set_bit(ICE_FLAG_ACL_ENA, pf->flags);
> +
>  	clear_bit(ICE_FLAG_PTP_SUPPORTED, pf->flags);
>  	if (func_caps->common_cap.ieee_1588)
>  		set_bit(ICE_FLAG_PTP_SUPPORTED, pf->flags);

[Severity: Medium]
When ICE_FLAG_ACL_ENA is set on a PF where ICE_FLAG_FD_ENA is clear, does
ice_set_channels() still block channel shrinking while ACL filters are
active?

ice_add_ntuple_ethtool() now allows programming ACL filters when only
ICE_FLAG_ACL_ENA is set, but ice_set_channels() still gates its check on
ICE_FLAG_FD_ENA:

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

If ethtool -L shrinks vsi->num_rxq below an active ACL rule's
orig_q_index, both the live TCAM entry and subsequent ice_acl_replay_fltrs()
replays continue steering matching traffic to a disabled or non-existent
Rx queue.

[ ... ]

> @@ -8005,6 +8114,46 @@ static void ice_rebuild(struct ice_pf *pf, enum ic=
e_reset_req reset_type)
>  		ice_rebuild_arfs(pf);
>  	}
> =20
> +	mutex_lock(&hw->fdir_fltr_lock);
> +	if (hw->acl_prof) {

[Severity: Medium]
Can ice_rebuild() (and ice_prepare_for_reset()) acquire hw->fdir_fltr_lock
after ice_deinit_pf() has already destroyed it during teardown?

On PCI remove and devlink driver_reinit, ice_deinit_pf() destroys
hw->fdir_fltr_lock before ice_deinit_dev() calls ice_service_task_stop()
to cancel an in-flight service task:

CPU0                              CPU1 (ice_service_task)
ice_remove() /
ice_devlink_reinit_down()
  ice_unload()
  ice_deinit_pf()
    mutex_destroy(&hw->fdir_fltr_lock)
                                  ice_reset_subtask()
                                    ice_rebuild()
                                      mutex_lock(&hw->fdir_fltr_lock)
                                        <-- use of destroyed mutex
  ice_deinit_dev()
    ice_service_task_stop()

Moving hw->fdir_fltr_lock initialization and destruction to
ice_init_dev()/ice_deinit_dev() (after ice_service_task_stop()) would
keep the mutex valid for the full lifetime of the service task.

[ ... ]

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
> +
>  	if (vsi && vsi->netdev)
>  		netif_device_attach(vsi->netdev);

[Severity: Medium]
Does ice_rebuild() need to recreate and zero the entire ACL table before
netif_device_attach() even when no ACL filters exist or NTUPLE is
disabled?

ice_acl_create_hw() -> ice_acl_create_tbl() -> ice_acl_init_tbl()
synchronously issues 1,024 to 2,048 AdminQ commands per PF (up to 8,192
across a 4-PF or 8-PF NIC on a device-wide reset), each polling in
ice_sq_done().  Running this unconditionally before netif_device_attach(),
link restoration, RDMA finalization, and LAG rebuild extends reset
downtime even when ACL is unused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218140021.2052=
9-1-marcin.szycik@linux.intel.com?part=3D11
