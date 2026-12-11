Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DE2606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 11:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=rEAP3D5u;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W522Y3Ol
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B084B6081B;
	Fri, 11 Dec 2026 11:11:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g0joO1nkO4VC; Fri, 11 Dec 2026 11:11:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 611506083B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796987488;
	b=iML/zP0cf5ePyjt/fK3jcxbH5sKizq73Sj3uUheEc+0NdMoq5eArqXQZwG0y/9z3mNgf
	 T402o9YhKxpfMDMklgzzz3SIq4EirFBMbHKs1OJ9R9drYksi7ot4j7DIId0wlEOfYCQdE
	 UNtpi8QpaP3jvrY9xY14UfjYcxB7FCNYKjOyaJA/Hg1z5ecPQ7IrauS3dgFcoYUW3lsyD
	 itEnyR2OMD64W4q35IhsMGnMFyGogeIxZq28lHojpHpANkwv4yVuE1pJ7rOcmpDFvohVI
	 y8pSzt5PNJaEzDBnMAf4hlkgfpXL7j/g1ZVCrD0mhog6eWt7SPS4+a3Tv9D+MJILJ/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796987488;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=SjyBSobyiT8s/YDKPmlgYSbIH7lyd+cNsrM5O89ZI80=;
	b=q8kg2/daKPzT1T8DQzR8NiAIVw07/DeRIHolZtsHPJSt87nVCm1muT77LqnCiwFmm7MW
	 z22W9j2ZjE069DcmZyqKNCozVZ8ENzPATqEBqpqQWNkInNw3a7O6HpE10Sy5NN1Ajai/w
	 w8YSn7o8ug1U34NHtQFAWHBA/HzfWIVR9sre/R70CyNdrSjefzFoN1LQXLfL2WL88tfr+
	 aLBx2Qsd7TBCPfT7PYPPjUg/LUwSPirKMr/aNq9F3PgEc7nsIkrmxYHjXlI7GH3IgSwQp
	 7aIQT45gbiYkyHXxhZFqLxwZ32hoVOLakE9hPUKf1+UupuKupJz6KHFPnvEJdZEgLZA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796987488;
	bh=SjyBSobyiT8s/YDKPmlgYSbIH7lyd+cNsrM5O89ZI80=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rEAP3D5ubAnVsnTs2jReDXtkk9n/qhAKbWzrqSIrledfUO9UNKu8iwr8mp173kS38
	 0IfBphR/BENSgKOA6235RXEfHbSpH2txmybtjvsx1WWUiiq1PHdQjFgHXx3WDinNoZ
	 qoEEqKIqBoUAfOBwAKT/wNL60eTmrvfSFsNcIm0XOHRhL42p0G4kn6/cQq2rC3WTEq
	 h3nyKOmgq7hlzxHym3f5y88XGXWh/0f2diOGpwifeZmTfJSGMRVuuWyJmGAJyjKQGU
	 yElodgd92edXAp/GqLkFBiP0pIQe7IHHekcFssJ5/4AkPIoJc99i0K7/lCQ0FntBIh
	 cyq42xFkxA1Rw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 611506083B;
	Fri, 11 Dec 2026 11:11:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A075A2FF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 11:11:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8684B40781
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 11:11:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f4pNtq5UpYHM for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 11:11:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 03D1D40904
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=W522Y3Ol
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 03D1D40904
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 11:11:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 856856126D;
 Fri, 11 Dec 2026 11:11:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 510A41F0092B;
 Fri, 11 Dec 2026 11:11:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796987482;
 bh=SjyBSobyiT8s/YDKPmlgYSbIH7lyd+cNsrM5O89ZI80=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=W522Y3Ols61K9onvHpn4vTgb85MVjio3NerTo2ZswqF/eXc19zxmPlN4QVWnj8ydY
 TP8VmII4pv7Tz3C6oBw+kkPEzNfjrNWIplCzYDBnl7B1cVRR4QLxobc+Pl13aoOw4M
 rlpsGA9suE9E42Q3Eo91k3jtoad6oViegpu+yts1u+3sN+dXHzgxfwcA9n73nZboeB
 Sit0uer3T5O3duZL4VXggLpZGAd3jczqhxMyaPsJ0ZsYJ9gMIJQMhVFHjuPtKuzxaw
 Hbw4SoLAXZFrR07Jma1OBeJs7DXN4HdMUE4GLdmPdy80YJbUm0JX7ush6v7Q4YBxkx
 /hIcetbfzvFOw==
Subject: Re: [PATCH net v4 1/2] ice: restore DDP state during PFR recovery
From: netdev-bot+sashiko@kernel.org
To: aaron.ma@canonical.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 aleksandr.loktionov@intel.com, henry.w.tieman@intel.com, qi.z.zhang@intel.com, 
 beilei.xing@intel.com, yahui.cao@intel.com, jia.guo@intel.com,
 simei.su@intel.com, intel-wired-lan@lists.osuosl.org
Date: Fri, 11 Dec 2026 11:11:20 +0000
Message-ID: <179698748086.3148.1158174271706302869@kernel.org>
In-Reply-To: <20261208080908.109246-1-aaron.ma@canonical.com>
References: <20261208080908.109246-1-aaron.ma@canonical.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] ice_remove() and the ice_probe() unroll_load path still let the
  service task (and ice_rebuild()) run while ice_unload() unregisters…
- [Medium] Incomplete DVM state restoration on a PFR where the package
  stayed loaded.
- [Medium] ice: udp_tunnel_nic_reset_ntf() on PFR drops pending tunnel
  port deletions
- [Medium] ice: setting ICE_DOWN before service task stop latches
  ICE_NEEDS_RESTART
- [Low] The patch bundles several independent fixes under the subject
  "ice: restore DDP state during PFR recovery", with two unrelated…
- [Low] The updated ice_init_pkg() kernel-doc says: "Next, if the package
  segment has not been initialized yet, the function will cache any…

--

ice: restore DDP state during PFR recovery

On PF reset, this patch reloads the cached DDP package and restores the
default DVM recipes. It serializes PF config clearing, package reload and
UDP tunnel replay per adapter with a new adapter->rebuild_lock. It also
moves vsi->netdev clearing under rtnl_lock(), adds netdev registration
checks to the rebuild path, and adds ice_service_task_stop() calls to
several teardown paths.

> Fixes: 462acf6aca85 ("ice: Enable DDP package download")
> Fixes: 8a37f9e2ff40 ("ice: move ice_deinit_dev() to the end of deinit paths")

[Severity: Low]
This isn't a bug, but would it make sense to split this into separate
patches?

The two Fixes: targets cover unrelated problems. 462acf6aca85 is about the
DDP/DVM reload on PFR. 8a37f9e2ff40 is about the service task teardown
ordering, which is what the new ice_service_task_stop() calls address in
ice_deinit(), the ice_probe() unwind and ice_devlink_reinit_up()/down().

The same patch also does several other things:

  - moves ice_clear_pf_cfg() before the package load for CORER/GLOBR
  - adds a UDP tunnel replay for every reset type
  - changes ice_update_recipe_lkup_idx() for all callers, including
    probe-time ice_set_dvm()
  - moves vsi->netdev clearing under rtnl and adds reg_state checks

The commit message doesn't say which bug the netdev changes fix.

As a single patch, the DDP fix can't be backported to kernels older than
8a37f9e2ff40 without teardown hunks that don't apply there. The teardown
fix also can't be taken without the larger PFR behaviour change.

> diff --git a/drivers/net/ethernet/intel/ice/ice_ddp.c b/drivers/net/ethernet/intel/ice/ice_ddp.c
> index d50c555851fbd..bf2c1eee8b332 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ddp.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ddp.c
> @@ -2183,10 +2183,11 @@ static void ice_fill_hw_ptype(struct ice_hw *hw)
>   * required to do packet processing. First, the function extracts package
>   * information such as version. Then it finds the ice configuration segment
>   * within the package; this function then saves a copy of the segment pointer
> - * within the supplied package buffer. Next, the function will cache any hints
> - * from the package, followed by downloading the package itself. Note, that if
> - * a previous PF driver has already downloaded the package successfully, then
> - * the current driver will not have to download the package again.
> + * within the supplied package buffer. Next, if the package segment has not
> + * been initialized yet, the function will cache any hints from the package,
> + * followed by downloading the package itself. Note, that if a previous PF
> + * driver has already downloaded the package successfully, then the current
> + * driver will not have to download the package again.

[ ... ]

> @@ -2233,8 +2234,9 @@ enum ice_ddp_state ice_init_pkg(struct ice_hw *hw, u8 *buf, u32 len)
>  	if (state)
>  		return state;
>  
> -	/* initialize package hints and then download package */
> -	ice_init_pkg_hints(hw, seg);
> +	/* initialize package hints on first load and then download package */
> +	if (hw->seg != seg)
> +		ice_init_pkg_hints(hw, seg);
>  	state = ice_download_pkg(hw, pkg, seg);

[Severity: Low]
Does the updated kernel-doc match the code? It now says "if the package
segment has not been initialized yet, the function will cache any hints
from the package, followed by downloading the package itself". That reads
as if the download is conditional as well.

Only ice_init_pkg_hints() is guarded by the hw->seg != seg check.
ice_download_pkg(), ice_init_pkg_regs() and ice_fill_blk_tbls() still run
on every call.

The doc also doesn't mention a side effect. Skipping ice_init_pkg_hints()
means ice_init_pkg() no longer clears hw->tnl through the memset at the top
of ice_init_pkg_hints(). Reload callers such as ice_load_pkg() after
CORER/GLOBR relied on that. The tunnel port clearing in ice_rebuild() now
only happens when vsi->netdev is NETREG_REGISTERED.

Could the comment be reworded to describe what the code does?

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index 9644b25e79355..14934e6a2d8bb 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -4296,6 +4296,56 @@ ice_load_pkg(const struct firmware *firmware, struct ice_pf *pf)
>  	set_bit(ICE_FLAG_ADV_FEATURES, pf->flags);
>  }
>  
> +static int ice_reload_pkg_pfr(struct ice_pf *pf)
> +{

[ ... ]

> +	/* PFR can lose DVM recipes after system suspend when the
> +	 * package itself remained loaded in firmware.
> +	 */
> +	if (state != ICE_DDP_PKG_SUCCESS && ice_is_dvm_ena(hw)) {
> +		mutex_lock(&hw->tnl_lock);
> +		err = ice_acquire_change_lock(hw, ICE_RES_WRITE);
> +		if (err) {
> +			mutex_unlock(&hw->tnl_lock);
> +			dev_err(dev, "failed to acquire change lock for DVM recipes: %d\n",
> +				err);
> +			return err;
> +		}
> +		err = ice_dvm_update_dflt_recipes(hw);

[Severity: Medium]
Does this restore all of the DVM state that ice_set_dvm() sets up at
probe? Besides Set VLAN Mode, the default recipes and the port params,
ice_set_dvm() in ice_vlan_mode.c also programs the DVM boost TCAM entries:

ice_vlan_mode.c:ice_set_dvm() {
    ...
	status = ice_set_dvm_boost_entries(hw);
    ...
}

When the package is still loaded, ice_dwnld_cfg_bufs() returns early:

	status = ice_acquire_global_cfg_lock(hw, ICE_RES_WRITE);
	if (status) {
		if (status == -EALREADY)
			return ICE_DDP_PKG_ALREADY_LOADED;

So ice_post_dwnld_pkg_actions()->ice_set_vlan_mode() is never reached,
and on this path only the recipes are rewritten.

The patch also replays the tunnel boost entries by clearing the hw->tnl
ports and calling udp_tunnel_nic_reset_ntf(). That suggests the boost TCAM
can be lost while the package stays loaded.

If so, would the DVM boost entries in the same TCAM also be missing after
a PFR that reports success? The dvm && !ice_is_dvm_ena(hw) check catches a
lost VLAN mode, but nothing here detects or restores missing DVM boost
entries.

[ ... ]

> @@ -4665,9 +4715,14 @@ static int ice_cfg_netdev(struct ice_vsi *vsi)
>  
>  static void ice_decfg_netdev(struct ice_vsi *vsi)
>  {
> +	struct net_device *netdev;
> +
> +	rtnl_lock();
>  	clear_bit(ICE_VSI_NETDEV_ALLOCD, vsi->state);
> -	free_netdev(vsi->netdev);
> +	netdev = vsi->netdev;
>  	vsi->netdev = NULL;
> +	rtnl_unlock();
> +	free_netdev(netdev);
>  }

[ ... ]

> @@ -5024,6 +5079,7 @@ static void ice_deinit(struct ice_pf *pf)
>  {
>  	set_bit(ICE_SERVICE_DIS, pf->state);
>  	set_bit(ICE_DOWN, pf->state);
> +	ice_service_task_stop(pf);
>  
>  	ice_deinit_pf_sw(pf);
>  	ice_dealloc_vsis(pf);

[Severity: Medium]
Can this ordering leave the PF permanently unusable after a devlink
driver_reinit reload?

ICE_DOWN is now set before ice_service_task_stop(). The service task
may already be inside ice_reset_subtask() at that point, either on the
ICE_RESET_OICR_RECV path or in ice_do_reset() after it passed its
ICE_DOWN check. In that case cancel_work_sync() waits while the reset
continues into ice_rebuild().

ice_rebuild() then sees ICE_DOWN at the top, jumps to clear_recovery
and sets ICE_NEEDS_RESTART.

Unlike ice_remove(), driver_reinit keeps the same struct ice_pf across
ice_devlink_reinit_down() and ice_devlink_reinit_up(). As far as I can
see, nothing in the driver ever clears ICE_NEEDS_RESTART: not
ice_devlink_reinit_up() and not ice_load().

So even when ice_devlink_reinit_up() returns 0, two things stay broken
until the module is reloaded:

  - ice_service_task_schedule() refuses to queue pf->serv_task.
  - ice_open_internal() returns -EIO on every open.

This only needs a reset in flight while the admin runs devlink dev
reload action driver_reinit.

Would it work to stop the service task first and only then set
ICE_DOWN, so an in-flight rebuild either completes or never starts?
Or should the reinit_up path clear ICE_NEEDS_RESTART and
ICE_RESET_FAILED, since the hardware is fully reinitialized there
anyway?

[Severity: High]
Can the service task still be running ice_reset_subtask() or ice_rebuild()
while ice_remove() frees the netdev? In ice_remove(), this stop only
happens after ice_unload():

ice_main.c:ice_remove() {
    ...
	ice_unload(pf);
	devl_unlock(priv_to_devlink(pf));

	ice_deinit(pf);
    ...
}

ice_unload() reaches ice_decfg_netdev(), which now calls free_netdev()
right after rtnl_unlock(). ICE_DOWN and ICE_SERVICE_DIS are not set until
ice_deinit().

The service task can therefore still run ice_reset_subtask() at the same
time. This can happen with a CORER/GLOBR/EMPR OICR (for example one started
by a sibling PF) or a TX timeout PFR request that arrives after the initial
reset-wait loop in ice_remove().

Several of those paths read vsi->netdev without rtnl and without the new
reg_state checks:

ice_prepare_for_reset():
	if (vsi->netdev)
		netif_device_detach(vsi->netdev);

ice_dis_vsi():
	if (vsi->netdev && (vsi->type == ICE_VSI_PF ||
			    vsi->type == ICE_VSI_SF)) {
		if (netif_running(vsi->netdev)) {

ice_rebuild()->ice_vsi_rebuild()->ice_vsi_alloc_rings():
		ring->netdev = vsi->netdev;

Suppose the task loads vsi->netdev before ice_decfg_netdev() clears it,
and then uses it after free_netdev(). Wouldn't that be a use-after-free of
the net_device?

The ice_probe() unroll_load path has the same ordering. ice_unload() runs
before ice_deinit(), while the service task started by ice_init() is still
active.

8a37f9e2ff40, named in the Fixes: tag, removed the early
ice_service_task_stop() and set_bit(ICE_DOWN) that used to run before
ice_unload() in ice_remove(). In this patch, ice_devlink_reinit_down()
does set ICE_DOWN and stop the service task before ice_unload().

Would using the same ordering in ice_remove() and the ice_probe() unwind
close this race? Checking reg_state under rtnl doesn't exclude the service
task, so that ordering would replace the new reg_state checks rather than
add to them.

[ ... ]

> @@ -7682,21 +7740,37 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
>  		goto err_init_ctrlq;
>  	}
>  
> +	mutex_lock(&pf->adapter->rebuild_lock);
> +	err = ice_clear_pf_cfg(hw);
> +	if (err)
> +		dev_err(dev, "clear PF configuration failed %d\n", err);
> +
>  	/* if DDP was previously loaded successfully */
> -	if (!ice_is_safe_mode(pf)) {
> -		/* reload the SW DB of filter tables */
> +	if (!err && !ice_is_safe_mode(pf)) {
>  		if (reset_type == ICE_RESET_PFR)
> -			ice_fill_blk_tbls(hw);
> +			err = ice_reload_pkg_pfr(pf);
>  		else
>  			/* Reload DDP Package after CORER/GLOBR reset */
>  			ice_load_pkg(NULL, pf);
> -	}
>  
> -	err = ice_clear_pf_cfg(hw);
> -	if (err) {
> -		dev_err(dev, "clear PF configuration failed %d\n", err);
> -		goto err_init_ctrlq;
> +		if (!err && !ice_is_safe_mode(pf)) {
> +			rtnl_lock();
> +			if (vsi && vsi->netdev &&
> +			    vsi->netdev->reg_state == NETREG_REGISTERED) {
> +				u16 i;
> +
> +				mutex_lock(&hw->tnl_lock);
> +				for (i = 0; i < hw->tnl.count; i++)
> +					hw->tnl.tbl[i].port = 0;
> +				mutex_unlock(&hw->tnl_lock);
> +				udp_tunnel_nic_reset_ntf(vsi->netdev);
> +			}
> +			rtnl_unlock();
> +		}
>  	}
> +	mutex_unlock(&pf->adapter->rebuild_lock);
> +	if (err)
> +		goto err_init_ctrlq;
>  
>  	ice_clear_pxe_mode(hw);
>  

[Severity: Medium]
Is udp_tunnel_nic_reset_ntf() safe to call here when the package was
not freshly downloaded? Its contract in include/net/udp_tunnel.h is
that the device has already forgotten all of its tunnel ports.

On a runtime PFR (ethtool reset, TX timeout recovery, RDMA function
reset), ice_download_pkg() normally returns ICE_DDP_PKG_ALREADY_LOADED.
ice_reload_pkg_pfr() then succeeds with
ICE_DDP_PKG_SAME_VERSION_ALREADY_LOADED. Nothing on that path rewrites
the Rx/Tx parser boost TCAM, so the tunnel entries programmed before
the reset are still live in hardware.

__udp_tunnel_nic_reset_ntf() clears UDP_TUNNEL_NIC_ENTRY_DEL and
UDP_TUNNEL_NIC_ENTRY_OP_FAIL on every entry. It also skips entries with
use_cnt == 0 without calling the unset_port callback.

A deletion can be pending at this point in two ways:

  - udp_tunnel_nic_device_sync_work() requeues itself whenever
    rtnl_trylock() fails, for example while vxlan_stop() or
    geneve_stop() hold rtnl.
  - If the work runs after ice_prepare_for_reset() has shut down the
    control queues, ice_udp_tunnel_unset_port()->ice_destroy_tunnel()
    fails and the entry is left marked DEL | OP_FAIL.

In either case ice_destroy_tunnel() is never called again to write the
never-match boost entry back. Meanwhile hw->tnl.tbl[i].port is zeroed
here and udp_tunnel_nic treats the slot as free.

The deleted VXLAN or GENEVE port then stays programmed in the parser.
UDP traffic to that port keeps being parsed as a tunnel until the slot
is reused or a CORER/GLOBR reloads the package. The CORER/GLOBR reload
path through ice_load_pkg() really does re-download the package, so
this looks specific to the PFR case.

Should the PF's active tunnel boost entries be restored to their
default templates before the ports are zeroed and
udp_tunnel_nic_reset_ntf() is called, when the package was already
loaded? Or should pending deletions be flushed before the reset is
signalled?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208080908.109246-1-aaron.ma%40canonical.com
